varying vec2 v_vTexcoord;
varying vec4 v_vColour;
void main(){vec4 c=texture2D(gm_BaseTexture,v_vTexcoord);if(c.g>0.70 && c.r<0.22 && c.b<0.22)discard;gl_FragColor=v_vColour*c;}
