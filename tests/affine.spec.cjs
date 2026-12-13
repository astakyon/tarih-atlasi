const {test,expect}=require('@playwright/test');
const affine=require('../assets/affine.js');
test('affine recovers rotation and scale',()=>{const points=[[0,0],[1,0],[0,1],[1,1],[.5,.5]].map(([u,v])=>{const [lat,lng]=affine.unproject(2500000+100000*u+20000*v,5000000+30000*u-90000*v);return {u,v,lat,lng}});const m=affine.fit(points);expect(m.rms).toBeLessThan(.001);expect(m.x[1]).toBeCloseTo(100000,3);expect(()=>affine.fit([points[0],points[0],points[0]])).toThrow()});
