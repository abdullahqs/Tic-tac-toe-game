/// @description Insert description here
// You can write your code in this editor
var xx;
var yy;
xx=mouse_x div 160;
yy=(mouse_y) div 160;

if(done==false && xx<4 && grid[# xx,yy] == -1 && xx>0  ) {
grid[# xx,yy]=player;
audio_play_sound(sound0, 10, false);
player=!player;
}
