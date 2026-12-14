varying vec2 v_vTexcoord;
varying vec4 v_vColour;
void main(){vec4 c=texture2D(gm_BaseTexture,v_vTexcoord);c.a*=smoothstep(0.4,0.75,c.a);if(c.a<0.025)discard;gl_FragColor=v_vColour*c;}
