/// @description Insert description here
// You can write your code in this editor
tie=true;
for(var row=0; row < ds_grid_width(grid);row++){
	for(var col=0;col< ds_grid_height(grid) ;col++){
		if(grid[# row,col]==-1)
			continue;
	
			//draw_sprite(sprite0,0,0,0);
		if(grid[# row,col]==1)
			draw_sprite(sprite1,0,(row*160),(col*160));
		if(grid[# row,col]==0)
			draw_sprite(sprite0,0,(row*160),(col*160));


		
	}
}
gg=window_get_width();
hh=window_get_height();
if(done==false){
	switch(player){
		case true: turn="circle"
		draw_text(gg-130,40,"player 2 turn "); break
		case false: turn="false"
		draw_text(2,30,"player 1  turn")
		;break
}
}
draw_text(2,2,"player one");
draw_text(2,14,"x");
draw_text(gg-100,2,"player two");
draw_text(gg-100,14,"circle");
//draw_text(gg-100,70,string(grid[# 1,2]));
for(var row=1; row < ds_grid_width(grid);row++){

		if(grid[# row,0]==1 &&grid[# row,1]==1 && grid[# row,2]==1 ){
			tie=false;
			draw_sprite(sprite4,1,10,120);
			done=true;
		}
		
		if(grid[# row,0]==0 && grid[# row,1]==0 && grid[# row,2]==0 ){
			draw_sprite(sprite4,0,10,120);
			tie=false;
			done=true;
		}

	}
		
for(var col=0; col < ds_grid_height(grid);col++){

		if(grid[# 1,col]==1 && grid[# 2,col]==1 && grid[# 3,col]==1 ){
			draw_sprite(sprite4,1,10,120);
			tie=false;
			done=true;
		}
		if(grid[# 1,col]==0 && grid[# 2,col]==0 && grid[# 3,col]==0 ){
			draw_sprite(sprite4,0,10,120);
			tie=false;
			done=true;
		}

	}

//check for diagonal 1 
if(grid[# 1,0]==1 && grid[# 2,1]==1 && grid[# 3,2]==1 ){
	draw_sprite(sprite4,1,10,120);
	tie=false;
	done=true;
}
if(grid[# 1,0]==0 && grid[# 2,1]==0 && grid[# 3,2]==0 ){
	draw_sprite(sprite4,0,10,120);
	tie=false;
	done=true;
}

//check for diagonal 2
if(grid[# 3,0]==1 && grid[# 2,1]==1 && grid[# 1,2]==1 ){
	draw_sprite(sprite4,1,10,120);
	done=true;
	tie=false;
}
if(grid[# 3,0]==0 && grid[# 2,1]==0 && grid[# 1,2]==0 ){
	draw_sprite(sprite4,0,10,120);
	tie=false;
	done=true;
}

//tie
for(var row=1; row < ds_grid_width(grid);row++){
	for(var col=0;col< ds_grid_height(grid) ;col++){
		if(grid[# row,col]==-1)
			tie=false;
	}
}
if(tie==true){
	draw_sprite(sprite4,2,10,120);
	done=true;
}
if(done==true)
Restart.visible=true;