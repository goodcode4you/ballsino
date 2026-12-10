"""Erzeugt winter.jpg und candy.jpg aus garten.jpg (Umfaerben, Boden weichzeichnen)."""
import numpy as np
from PIL import Image
def rgb2hsv(im):
    r,g,b=im[...,0],im[...,1],im[...,2]
    mx=im.max(-1); mn=im.min(-1); d=mx-mn+1e-9
    h=np.where(mx==r,((g-b)/d)%6,np.where(mx==g,(b-r)/d+2,(r-g)/d+4))/6
    s=np.where(mx>0,(mx-mn)/(mx+1e-9),0); return h%1,s,mx
def hsv2rgb(h,s,v):
    i=np.floor(h*6)%6; f=h*6-np.floor(h*6); p=v*(1-s); q=v*(1-f*s); t=v*(1-(1-f)*s)
    out=np.zeros(h.shape+(3,))
    for k,(a,b,c) in enumerate([(v,t,p),(q,v,p),(p,v,t),(p,q,v),(t,p,v),(v,p,q)]):
        m=i==k; out[m]=np.stack([a[m],b[m],c[m]],-1)
    return out
im=np.asarray(Image.open('assets/sprites/garten.jpg').convert('RGB')).astype(float)/255
h,s,v=rgb2hsv(im)
green=np.clip(1-np.abs(h-0.25)/0.13,0,1)*np.clip(s*2.5,0,1)
lum=0.3*im[...,0]+0.59*im[...,1]+0.11*im[...,2]
snow=np.stack([0.80+0.22*lum,0.87+0.15*lum,0.96+0.06*lum],-1)*(0.85+0.35*(v[...,None]-0.5))
gray=lum[...,None]*np.array([0.95,1.0,1.08])*1.08
skym=np.clip(1-np.abs(h-0.57)/0.08,0,1)*np.clip(s*3,0,1)
rest=np.clip(1-green-skym,0,1)
winter=green[...,None]*snow+skym[...,None]*(im*np.array([0.95,0.98,1.03]))+rest[...,None]*gray
Image.fromarray((np.clip(winter,0,1)*255).astype(np.uint8)).save('/tmp/winter.jpg',quality=90)
h2=np.where(green>0.15,(0.93+(h-0.25)*0.6)%1,h)
h2=np.where(skym>0.3,0.80,h2)
s2=np.where(green>0.15,s*0.55,np.where(skym>0.3,s*0.5,s*0.9))
v2=np.clip(v*1.05+0.05,0,1)
candy=hsv2rgb(h2,s2,v2)
Image.fromarray((np.clip(candy,0,1)*255).astype(np.uint8)).save('/tmp/candy.jpg',quality=90)
a=Image.open('/tmp/winter.jpg').resize((360,640)); b=Image.open('/tmp/candy.jpg').resize((360,640)); g=Image.open('assets/sprites/garten.jpg').resize((360,640))
c=Image.new('RGB',(1080,640)); c.paste(g,(0,0)); c.paste(a,(360,0)); c.paste(b,(720,0)); c.save('/tmp/bgs.png')
from PIL import ImageFilter
rng=np.random.default_rng(3)
def soften(path,mask,r,sparkle):
    a=Image.open(path); b=a.filter(ImageFilter.GaussianBlur(r))
    A=np.asarray(a).astype(float)/255; B=np.asarray(b).astype(float)/255
    m=np.asarray(Image.fromarray((np.clip(mask*1.3,0,1)*255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(4))).astype(float)[...,None]/255
    out=A*(1-m)+B*m
    sp=(rng.random(out.shape[:2])>0.9985)&(m[...,0]>0.5)
    out[sp]=np.clip(out[sp]+sparkle,0,1)
    out=np.asarray(Image.fromarray((np.clip(out,0,1)*255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(0.6))).astype(float)/255
    return out
w=soften('/tmp/winter.jpg',green,7,0.25)
w=np.clip(w*1.06+0.02,0,1)
Image.fromarray((w*255).astype(np.uint8)).save('assets/sprites/winter.jpg',quality=88)
c=soften('/tmp/candy.jpg',green,7,0.2)
Image.fromarray((c*255).astype(np.uint8)).save('assets/sprites/candy.jpg',quality=88)
a=Image.open('assets/sprites/winter.jpg').resize((360,640)); b=Image.open('assets/sprites/candy.jpg').resize((360,640))
cc=Image.new('RGB',(720,640)); cc.paste(a,(0,0)); cc.paste(b,(360,0)); cc.save('/tmp/bgs2.png')
