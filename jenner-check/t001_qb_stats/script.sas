/* Adapted from "SAS Quarterback Statistics.sas" (huntleo5/SAS).
   Original reads pg1.totalqb via a LIBNAME pointed at a local course
   data folder (/home/huntleo/EPG194/data). Substituted here with a
   small inline mock dataset carrying the same named columns
   ("PASS.EFF"n, "COM.PERCENT"n, "PASS.TD"n, "PASS.YDS"n, "INT"n) so the
   original PROC PRINT / PROC CORR / PROC SGPLOT / PROC REG logic runs
   unmodified against realistic 2023-style NCAA QB passing stats. */

data totalqb;
	input Player $ Team $ "COM.PERCENT"n "PASS.EFF"n "PASS.TD"n "PASS.YDS"n "INT"n;
	datalines;
Williams Washington 72.4 187.5 35 4327 6
Nix Oregon 74.2 174.7 45 3592 3
Milroe Alabama 61.7 156.5 26 2755 11
Daniels LSU 72.2 199.3 40 3812 4
McCarthy Michigan 71.5 172.1 22 2991 4
Penix Washington 65.4 172.2 36 4903 9
Leonard Duke 65.1 148.7 23 3526 15
Ewers Texas 69.4 168.7 22 3479 9
Rattler SouthCarolina 65.4 145.4 19 3186 10
Maiava Fresno 66.9 146.3 20 3157 9
Plumlee Tulane 64.2 142.5 22 2837 8
Klubnik Clemson 65.5 143.9 19 2967 13
Beck Georgia 63.6 136.3 24 3538 15
Hartman NotreDame 62.9 138.9 24 2689 11
Bazelak Missouri 60.2 121.4 12 2158 12
;
run;

ods rtf file="./QBstats.rtf" style=Journal startpage=no;

*Print the data set;
title "2023 NCAA Quarterback Passing Statistics";

proc print data=totalqb (obs=20);
run;

title;

*Calculate correlations among variables as they relate to Pass.Eff;
title "Passing Statistic Correlation Coefficients as They Relate to Passing Efficiency";

proc corr data=totalqb;
	var "PASS.EFF"n;
	with _numeric_;
run;

title;

*Visualize above correlations through scatterplots;
title "Scatterplot of Passing Efficiency Rating vs. Completion Percentage";

proc sgplot data=totalqb;
	SCATTER X = "PASS.EFF"n Y = "COM.PERCENT"n;
run;

title;

title "Scatterplot of Passing Efficiency Rating vs. Passing Touchdowns Thrown";

proc sgplot data=totalqb;
	SCATTER X = "PASS.EFF"n Y = "PASS.TD"n;
run;

title;

title "Scatterplot of Passing Efficiency Rating vs. Passing Yards Thrown";

proc sgplot data=totalqb;
	SCATTER X = "PASS.EFF"n Y = "PASS.YDS"n;
run;

title;

title "Scatterplot of Passing Efficiency Rating vs. Interceptions Thrown";

proc sgplot data=totalqb;
	SCATTER X = "PASS.EFF"n Y = "INT"n;
run;

title;

*Perform Multiple Regression to determine best fitted model;
title "Regression Analysis";

proc reg data=totalqb;
	model "PASS.EFF"n = "COM.PERCENT"n "INT"n "PASS.TD"n "PASS.YDS"n / selection=adjrsq sse aic;
run;
quit;

title;

ods rtf close;
