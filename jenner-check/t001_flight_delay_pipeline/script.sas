/* BAN130 Final Project - Group 6
	Arunadevi Krishnan
	Dhananjay Kumar
	Manish Kumar
	Pratik Harshad Gherwada	*/
	
/* importing the flight delay file: a 99-row sample of FlightDelaysMain.xlsx, inline (dates as SAS dates) */
data flight;
input CRS_DEP_TIME CARRIER $ DEP_TIME DEST $ DISTANCE FL_DATE FL_NUM ORIGIN $ Weather DAY_WEEK DAY_OF_MONTH TAIL_NUM $ Flight_status $;
format FL_DATE date9.;
datalines;
1455 OH 1455 JFK 184 . 5935 BWI 0 4 1 N940CA ontime
1455 DL 1458 . 213 16071 746 DCA 0 4 1 N918DE ontime
850 UA 841 LGA 229 16071 846 IAD 0 4 1 N513UA ontime
900 US 858 LGA 214 16071 2164 DCA 0 4 1 N709UW ontime
1455 OH 1455 . 184 16072 . BWI 0 5 2 N995CA ontime
1245 DH 1249 LGA 229 16072 7208 IAD 0 5 2 N688BR ontime
1500 MQ 1456 LGA 214 16072 4968 DCA 0 5 2 N708MQ ontime
850 UA 850 LGA 229 16072 846 IAD 0 5 2 N556UA ontime
1900 RU 1856 EWR 213 16072 2385 IAD 0 5 2 N11107 ontime
1455 DL 1505 JFK 213 16073 746 DCA 0 6 3 N997DL delayed
1830 DL 1829 LGA 214 16073 1764 DCA 0 6 3 N242DL ontime
1530 MQ 1600 JFK 213 16073 4752 DCA 0 6 3 N734MQ delayed
850 UA 849 LGA 229 16073 846 IAD 0 6 3 N567UA ontime
1400 RU 1356 EWR 199 16073 2216 DCA 0 6 3 N17513 ontime
1455 OH 1605 JFK 184 16074 5935 BWI 0 7 4 N973CA delayed
1430 DL 1432 LGA 214 16074 1756 DCA 0 7 4 N221DL ontime
1530 MQ 1534 JFK 213 16074 4752 DCA 0 7 4 N712MQ delayed
1830 MQ 1858 JFK 213 16074 4784 DCA 0 7 4 N727MQ delayed
1500 MQ 1458 LGA 214 16074 4968 DCA 0 7 4 N727MQ delayed
1900 MQ 1936 LGA 214 16074 4976 DCA 0 7 4 N719MQ delayed
850 UA 849 LGA 229 16074 846 IAD 0 7 4 N559UA ontime
1455 RU 1615 EWR 169 16074 2403 BWI 0 7 4 N14943 delayed
1630 CO 1833 EWR 199 16074 810 DCA 0 7 4 N16649 delayed
1730 RU 1952 EWR 199 16074 2097 DCA 0 7 4 N12136 delayed
1400 RU 1356 EWR 199 16074 2216 DCA 0 7 4 N16987 delayed
1900 RU 2120 EWR 199 16074 2336 DCA 0 7 4 N12569 delayed
1640 DH 1638 JFK 213 16075 6155 DCA 0 1 5 N424FJ delayed
1240 DH 1312 JFK 228 16075 7806 IAD 0 1 5 N305UE delayed
1930 DL 1955 LGA 214 16075 1766 DCA 0 1 5 N241DL delayed
1100 MQ 1103 LGA 214 16075 4960 DCA 0 1 5 N706MQ ontime
850 UA 848 LGA 229 16075 846 IAD 0 1 5 N516UA ontime
759 CO 757 EWR 199 16075 806 DCA 0 1 5 N14654 ontime
1455 DH 1453 JFK 228 16076 7808 IAD 0 2 6 N315UE ontime
800 MQ 817 LGA 214 16076 4954 DCA 0 2 6 N614MQ ontime
850 UA 850 LGA 229 16076 846 IAD 0 2 6 N501UA ontime
1455 RU 1451 EWR 169 16076 2403 BWI 0 2 6 N29917 ontime
1640 DH 1639 JFK 213 16077 6155 DCA 0 3 7 N408FJ ontime
1930 DL 1927 LGA 214 16077 1766 DCA 0 3 7 N224DA ontime
1700 US 1656 LGA 214 16077 2180 DCA 0 3 7 N744UW ontime
645 RU 641 EWR 199 16077 2761 DCA 0 3 7 N16147 ontime
1230 DL 1231 LGA 214 16078 1752 DCA 0 4 8 N242DL ontime
1000 US 958 LGA 214 16078 2166 DCA 0 4 8 N719UW ontime
1500 RU 1452 EWR 213 16078 2156 IAD 0 4 8 N13132 ontime
1455 DL 1506 JFK 213 16079 746 DCA 0 5 9 N951DL ontime
1700 MQ 1658 LGA 214 16079 4972 DCA 0 5 9 N707MQ ontime
840 DH 840 EWR 213 16079 7299 IAD 0 5 9 N698BR ontime
2120 DH 2126 JFK 228 16080 7814 IAD 0 6 10 N642BR ontime
700 RU 657 EWR 169 16080 2703 BWI 0 6 10 N10575 ontime
2120 DH 2155 JFK 228 16081 7814 IAD 0 7 11 N674BR delayed
1100 US 1057 LGA 214 16081 2168 DCA 0 7 11 N722UW ontime
1730 RU 1723 EWR 199 16081 2097 DCA 0 7 11 N16976 ontime
1230 DL 1230 LGA 214 16082 1752 DCA 0 1 12 N241DL ontime
1000 US 955 LGA 214 16082 2166 DCA 0 1 12 N724UW ontime
1359 RU 1348 EWR 199 16082 2216 DCA 0 1 12 N12540 ontime
630 DL 629 LGA 214 16083 1740 DCA 0 2 13 N223DZ ontime
1700 MQ 1811 LGA 214 16083 4972 DCA 0 2 13 N727MQ delayed
1300 CO 1258 EWR 199 16083 808 DCA 0 2 13 N16646 ontime
1240 DH 1243 JFK 228 16084 7806 IAD 0 3 14 N330UE ontime
800 MQ 757 LGA 214 16084 4954 DCA 0 3 14 N734MQ ontime
1455 RU 1449 EWR 169 16084 2403 BWI 0 3 14 N14570 ontime
1245 DH 1310 LGA 229 16085 7208 IAD 0 4 15 N683BR ontime
800 MQ 800 LGA 214 16085 4954 DCA 0 4 15 N738MQ delayed
1300 CO 1256 EWR 199 16085 808 DCA 0 4 15 N17614 ontime
2120 DH 2127 JFK 228 16086 7814 IAD 0 5 16 N624BR ontime
1600 MQ 1705 LGA 214 16086 4970 DCA 0 5 16 N704MQ delayed
735 CO 729 EWR 199 16086 806 DCA 0 5 16 N16648 ontime
2120 DH 2136 JFK 228 16087 7814 IAD 0 6 17 N706BR delayed
700 RU 658 EWR 169 16087 2703 BWI 0 6 17 N14991 ontime
1610 DH 1706 JFK 228 16088 7816 IAD 0 7 18 N332UE delayed
1900 US 1855 LGA 214 16088 2184 DCA 0 7 18 N755UW ontime
1240 DH 1237 JFK 228 16089 7806 IAD 0 1 19 N691BR ontime
1500 MQ 1534 LGA 214 16089 4968 DCA 0 1 19 N723MQ delayed
1300 CO 1253 EWR 199 16089 808 DCA 0 1 19 N14639 ontime
640 DH 635 LGA 229 16090 7790 IAD 0 2 20 N698BR ontime
600 MQ 548 JFK 213 16090 4760 DCA 0 2 20 N721MQ ontime
2000 US 1957 LGA 214 16090 2186 DCA 0 2 20 N744UW ontime
700 RU 708 EWR 213 16090 2855 IAD 0 2 20 N28518 delayed
1630 DL 1632 LGA 214 16091 1760 DCA 0 3 21 N3734B delayed
1300 US 1255 LGA 214 16091 2172 DCA 0 3 21 N766UW ontime
1630 RU 1648 EWR 199 16091 2181 DCA 0 3 21 N36915 delayed
830 DL 831 LGA 214 16092 1744 DCA 0 4 22 N231DN ontime
850 UA 847 LGA 229 16092 846 IAD 0 4 22 N558UA ontime
1710 DH 1706 EWR 213 16092 7302 IAD 0 4 22 N627BR ontime
1645 DH 1642 JFK 228 16093 7810 IAD 0 5 23 N321UE ontime
1300 MQ 1253 LGA 214 16093 4964 DCA 0 5 23 N701MQ delayed
735 CO 728 EWR 199 16093 806 DCA 0 5 23 N15659 ontime
1645 DH 1644 JFK 228 16094 7810 IAD 0 6 24 N313UE ontime
1455 RU 1453 EWR 169 16094 2229 BWI 0 6 24 N14945 ontime
1645 DH 1641 JFK 228 16095 7810 IAD 0 7 25 N332UE ontime
1000 US 954 LGA 214 16095 2166 DCA 0 7 25 N767UW ontime
845 RU 840 EWR 213 16095 2254 IAD 0 7 25 N13936 ontime
1330 DL 1328 LGA 214 16096 1754 DCA 0 1 26 N231DN ontime
2100 US 2118 LGA 214 16096 2188 DCA 0 1 26 N760UW delayed
840 DH 837 JFK 228 16097 7800 IAD 0 2 27 N670BR delayed
1000 US 956 LGA 214 16097 2166 DCA 0 2 27 N724UW ontime
1040 DH 1038 LGA 229 16098 7792 IAD 0 3 28 N329UE ontime
630 US 628 LGA 214 16098 1479 DCA 0 3 28 N758UW ontime
1359 RU 1355 EWR 199 16098 2216 DCA 0 3 28 N13914 ontime
830 DL 834 LGA 214 16099 1744 DCA 0 4 29 N225DL delayed
;
run;

title 'First 100 observation of FlightsDelays dataset';
proc print data=flight(obs=100);
run;

title 'Identifying the missing values using mean proc';
proc means data=flight nmiss n;
run;

*Fixing the time variable dep_time crs_dep_time;
data flight_new;
set flight;
departure_time = input(put(dep_time,z4.),hhmmss4.) ;
format departure_time time5. ;
crs_departure_time = input(put(crs_dep_time,z4.),hhmmss4.) ;
format crs_departure_time time5.;
drop dep_time crs_dep_time;
rename departure_time=dep_time;
rename crs_departure_time=crs_dep_time;
run;


*Section A;

*Step 1;
proc format;
	value missingcount
 .='missing' other='notmissing';
	value $Missingchar ' '='Missing' other='NonMissing';
run;

proc freq data=flight_new;
	table CRS_DEP_TIME DEP_TIME DISTANCE FL_DATE FL_NUM carrier dest flight_status 
		origin tail_num Weather DAY_WEEK DAY_OF_MONTH /missing;
	format CRS_DEP_TIME missingcount.  DEP_TIME missingcount.  DISTANCE 
		missingcount. FL_DATE missingcount. FL_NUM missingcount. Weather 
		missingcount. DAY_WEEK missingcount. DAY_OF_MONTH 
		missingcount. carrier $missingchar. dest $missingchar. 
		flight_status $missingchar. origin $missingchar. tail_num $missingchar.;
run;

data flight_new2;
	set flight_new;
	if missing(crs_dep_time) or missing(dep_time) or missing(distance) or 
		missing(fl_date) or missing(fl_num) or missing(carrier) or missing(dest) or 
		missing(dest) or missing(flight_status) or missing(origin) or 
		missing(tail_num) then
			delete;
run;

title 'Checking missing values after handling';
proc means data=flight_new2 nmiss n;
run;

*Step 2;

data flightdelays replace;
set flight_new2;
	where Origin="DCA";
	if Flight_status="delayed" then
		DelayedFlight=1;
	else if Flight_status="ontime" then
		DelayedFlight=0;
	if Flight_status="delayed" then
	delay_time_minutes=(dep_time-crs_dep_time)/60;
	else delay_time_minutes=0;
run;

*Step 3;
data flight_delay replace;
set flightdelays;
where fl_date<01/09/2004;
where flight_status="delayed";
run;

proc sql;
create table delayed_avg as
select avg(delay_time_minutes) as delayed_avg_minutes, dest from flight_delay group by dest;
run;

proc sgplot data=delayed_avg;
  yaxis label="delayed_avg_minutes" max=60;
  vbar dest / response=delayed_avg_minutes;  
  run;
  
*Step 4;
proc sql;
create table flight_count as
select count(distinct fl_num) as flight_count, carrier, fl_date 
 from flightdelays  group by carrier,fl_date;

create table mean_flights as 
select round(avg(flight_count)) as mean_flights, carrier from flight_count group by carrier;
run;

title "Flights per day for Carrier RU";
proc sgplot data=flight_count ;
where carrier="RU";
   scatter y=flight_count x=fl_date ;
run;

title "Average flights per day by Carrier";
proc sgplot data=mean_flights ;
  yaxis label="mean_flights" max=25;
  vbar carrier  / response=mean_flights;  
  run;

*Step 5;
proc univariate data=flightdelays;
var distance delay_time_minutes;
histogram ;
run;

*Step 6;
ods noproctitle;
ods graphics / imagemap=on;

title "Flight status by Origin";
proc means data=flight_new2 nonobs chartype n vardef=df;
	var FL_NUM;
	class ORIGIN Flight_status;
run;

title "Flight Status for different carrier";
proc means data=flight_new2 nonobs chartype  n vardef=df;
	var FL_NUM;
	class Flight_status CARRIER;
run;

title "Destination and distance affecting flight status ";
proc means data=flight_new2 nonobs chartype n vardef=df;
	var FL_NUM;
	class Flight_status DEST DISTANCE;
run;

title "Weather affecting flight status";
proc means data=flight_new2 nonobs chartype n vardef=df;
	var FL_NUM;
	class Flight_status Weather ORIGIN;
run;

*Section B;

*step-1;
data FlightDelaysTrainingData replace;
set flightdelays (drop= DAY_WEEK DAY_OF_MONTH TAIL_NUM flight_status );
run;

proc export data=FlightDelaysTrainingData
outfile="FlightDelaysTrainingData.csv" dbms=csv;
run;

title 'Contents on the data reduction data set - FlightDelaysTrainingData';
proc contents data= FlightDelaysTrainingData varnum;
run;

*Step 2;

data FlightDelaysTrainingData;
set FlightDelaysTrainingData;
if carrier="CO" then carrier_num=1;
else if carrier='DH' then carrier_num=2;
else if carrier='DL' then carrier_num=3;
else if carrier='MQ' then carrier_num=4;
else if carrier='OH' then carrier_num=5;
else if carrier='RU' then carrier_num=6;
else if carrier='US' then carrier_num=7;
else if carrier='UA' then carrier_num=9;
if origin="BWI" then origin_num=1;
else if origin="DCA" then origin_num=2;
else if origin="IAD" then origin_num=3;
if dest="EWR" then dest_num=1;
else if dest="JFK" then dest_num=2;
else if dest="LGA" then dest_num=3;
drop carrier origin dest;
rename origin_num=origin;
rename carrier_num=carrier;
rename dest_num=dest;
run;

title 'Data after conversion';
proc print data=FlightDelaysTrainingData (obs=5);
run;

*Creating a reference tables for data conversion;
proc sql;
create table referencetable
 (carrier_no num,carrier char(20),
 origin_no num, origin char(20),
 dest_no num, dest char(20));
quit;

Proc sql;
Insert into referencetable values(1, 'CO',1,'BWI',1,'EWR');
Insert into referencetable values(2, 'DH',2,'DCA',2,'JFK');
Insert into referencetable values(3, 'DL',3,'IAD',3,'LGA');
Insert into referencetable (carrier_no,carrier)values (4, 'MQ');
Insert into referencetable (carrier_no,carrier) values(5, 'OH');
Insert into referencetable (carrier_no,carrier) values(6, 'RU');
Insert into referencetable (carrier_no,carrier) values(7, 'US');
Insert into referencetable (carrier_no,carrier) values(8, 'UA');

title 'Data after conversion reference table';
proc sql;
select origin_no,origin from referencetable 
where origin_no=2;

*Step-3;
title "Fitting a Prediction Model for Flight Delay";
*Removed dest, origin and distance field as they did not add value to the model, 
removing those variables increased the R-squared value by approx 15%;
proc pls data=FlightDelaysTrainingData plots=all;
            model delayedflight=weather|carrier;
run;