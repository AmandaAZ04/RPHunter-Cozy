"""Integrity checks for the native project. Run with Python 3, no dependencies."""
from pathlib import Path
import json, struct, wave

root = Path(__file__).resolve().parents[1]
project = json.loads((root / 'RPHunter_Cozy.yyp').read_text(encoding='utf-8'))
errors = []
names = set()
checks = 0

def require(condition, message):
    global checks
    checks += 1
    if not condition: errors.append(message)

event_names = {0: 'Create', 3: 'Step', 8: 'Draw', 12: 'CleanUp'}
for entry in project['resources']:
    path = root / entry['id']['path']
    require(path.is_file(), f'Missing resource: {path}')
    if not path.is_file(): continue
    resource = json.loads(path.read_text(encoding='utf-8'))
    name = resource['name']
    require(name not in names, f'Duplicate asset: {name}')
    names.add(name)
    require(name == entry['id']['name'], f'Inconsistent asset name: {name}')
    kind = resource['resourceType']
    if kind == 'GMSprite':
        frames = resource['frames']
        require(len(frames) == int(resource['sequence']['length']), f'Frame count: {name}')
        for frame in frames:
            png = path.parent / (frame['name'] + '.png')
            require(png.is_file(), f'Missing PNG: {png}')
            if png.is_file():
                data = png.read_bytes()
                require(data[:8] == b'\x89PNG\r\n\x1a\n', f'Invalid PNG: {png}')
                require(struct.unpack('>II', data[16:24]) == (resource['width'], resource['height']), f'PNG dimensions: {png}')
            for layer in resource['layers']:
                require((path.parent / 'layers' / frame['name'] / (layer['name'] + '.png')).is_file(), f'Missing editable layer: {name}')
    elif kind == 'GMObject':
        for event in resource['eventList']:
            evpath = path.parent / f"{event_names[event['eventType']]}_{event['eventNum']}.gml"
            require(evpath.is_file() and evpath.stat().st_size > 0, f'Missing event: {evpath}')
        for field in ['spriteId', 'spriteMaskId', 'parentObjectId']:
            value = resource.get(field)
            if value: require((root / value['path']).is_file(), f'Broken object reference: {name}/{field}')
    elif kind == 'GMSound':
        wavpath = path.parent / resource['soundFile']
        require(wavpath.is_file(), f'Missing audio: {name}')
        if wavpath.is_file():
            with wave.open(str(wavpath)) as sound:
                require(sound.getnframes() > 0 and sound.getnchannels() == 1, f'Audio format: {name}')
    elif kind == 'GMRoom':
        instances = [i for layer in resource['layers'] for i in layer.get('instances', [])]
        require(len({i['name'] for i in instances}) == len(instances), 'Duplicate room instance')
        require({i['name'] for i in instances} == {i['name'] for i in resource['instanceCreationOrder']}, 'Incomplete creation order')
        for instance in instances:
            require((root / instance['objectId']['path']).is_file(), f'Missing room object: {instance["name"]}')
        first = resource['instanceCreationOrder'][0]['name']
        require(next(i for i in instances if i['name'] == first)['objectId']['name'] == 'obj_world', 'World must initialize before collectibles and player')

require({'obj_player', 'obj_world', 'rm_bosque_luciernagas'} <= names, 'Core assets missing')
if errors:
    raise SystemExit('\n'.join(errors))
print(f'PASS: {checks} checks, {len(names)} assets. Native references, sprites, sounds and room order are consistent.')
