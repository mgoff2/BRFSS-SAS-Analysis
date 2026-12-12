/* Simulated stand-in for the "combination" data set: 80 respondents,
   same variable names as the original (gender, depressed, heavy, ...). */
data combination;
	call streaminit(2019);
	do i = 1 to 80;
		if rand("uniform") < 0.48 then gender = "F"; else gender = "M";
		if rand("uniform") < 0.17 then depressed = 1; else depressed = 0;
		heavy = (rand("uniform") < 0.21);
		high = (rand("uniform") < 0.5);
		binge = (rand("uniform") < 0.25);
		output;
	end;
	drop i;
run;

/* As written in the program: "depression" is not a variable in combination */
data drinkers_as_written;
	set combination;
	if depression = 1 then heavy2 = 1;
	else delete;
run;

/* Same step with the variable the program defined earlier: "depressed" */
data drinkers_fixed;
	set combination;
	if depressed = 1 then heavy2 = 1;
	else delete;
run;

proc sql;
	select "as written" as version, count(*) as respondents from drinkers_as_written
	union all
	select "with depressed", count(*) from drinkers_fixed;
quit;

proc freq data=drinkers_fixed;
	tables gender;
run;
