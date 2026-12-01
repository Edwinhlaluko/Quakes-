/* mock rows with the QUAKES.csv column shape (the csv itself is not in the repo) */
data quakes;
	infile datalines dlm=',' dsd truncover;
	input id Latitude Longitude Depth Magnitude dNearestStation RootMeanSquareTime Type :$12.;
datalines;
1,35.12,-117.60,5.2,2.1,0.05,0.18,earthquake
2,35.15,-117.55,8.4,3.4,0.07,.,earthquake
3,34.98,-117.71,0.5,1.8,.,0.21,explosion
4,35.30,-117.40,12.3,4.6,0.09,0.30,earthquake
5,35.02,-117.66,2.0,2.2,0.04,0.12,quarry
6,35.44,-117.20,25.7,6.3,0.11,0.35,earthquake
7,35.21,-117.52,1.1,1.5,.,0.09,mining_exp
8,35.09,-117.80,3.3,2.9,0.06,0.22,landslide
9,35.33,-117.35,30.1,5.1,0.08,0.28,rock_burst
10,35.05,-117.62,6.7,3.0,0.07,0.19,earthquake
11,35.18,-117.58,22.4,4.2,0.10,.,earthquake
12,35.27,-117.47,0.9,1.9,0.03,0.11,explosion
;
run;


title 'Number and types of quakes in the region';
proc sgplot data = WORK.QUAKES;
	vbar type/ 
	stat=sum
	fillattrs= (color  = blue)
	datalabel
	nooutline
	barwidth=0.5;
run;

title 'Histogram showing count of magnitude';
proc sgplot data=WORK.QUAKES;
	histogram Magnitude / scale=count;
	yaxis grid;
run;

title 'Histogram of depth';
proc sgplot data=WORK.QUAKES;
	histogram Depth /;
	yaxis grid;
run;

title 'The depths with the highest magnitudes';
proc sgplot data=WORK.QUAKES;
	where magnitude >4;
	heatmap x=Depth y=Magnitude / name='HeatMap';
	gradlegend 'HeatMap';
run;
