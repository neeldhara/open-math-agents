from pathlib import Path
import os, subprocess, tempfile, shutil
here = Path(__file__).resolve().parent / 'lean'
modules = ['Copy', 'CutTree', 'Host', 'Plant', 'Group', 'Endgame', 'Interface', 'Descent', 'Arborescence', 'ArbFinset', 'DrossHavet', 'Reach', 'Cut', 'Neighbour', 'SinkPairs', 'FourNinths', 'PureThird', 'PureOrders', 'HostCount']
with tempfile.TemporaryDirectory() as tmp:
    env = os.environ.copy()
    env['LEAN_PATH'] = tmp + os.pathsep + env.get('LEAN_PATH','')
    for name in modules:
        f = Path(tmp) / (name + '.lean')
        shutil.copy2(here / f.name, f)
        subprocess.run(['lean','-R',tmp,'-o',f.with_suffix('.olean'),f],env=env,check=True)
        subprocess.run(['leanchecker',name],env=env,check=True)
        print('Checked',name,flush=True)
