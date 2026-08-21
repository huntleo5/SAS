/* Adapted from "proc freq with sgplot.sas" (huntleo5/SAS).
   Original reads pg1.np_species and pg1.np_codelookup via a LIBNAME
   pointed at a local course data folder. Substituted here with small
   inline mock datasets carrying the same column names (Species_ID,
   Category for np_species; Type, Region for np_codelookup) so the
   original PROC FREQ / PROC SGPLOT logic runs unmodified. Values are
   pipe-delimited in DATALINES (DSD) to hold the multi-word Category /
   Type values (e.g. "Vascular Plant", "National Historic Site")
   cleanly. */

data np_species;
	infile datalines dsd dlm='|';
	length Species_ID $12 Category $20;
	input Species_ID $ Category $;
	datalines;
EVER-0001|Mammal
EVER-0002|Bird
EVER-0003|Reptile
EVER-0004|Vascular Plant
EVER-0005|Amphibian
EVER-0006|Fish
EVER-0007|Bird
EVER-0008|Mammal
EVER-0009|Vascular Plant
EVER-0010|Reptile
BISC-0001|Fish
BISC-0002|Mammal
YELL-0001|Mammal
YELL-0002|Bird
EVER-0011|Bird
;
run;

data np_codelookup;
	infile datalines dsd dlm='|';
	length Type $30 Region $10;
	input Type $ Region $;
	datalines;
National Park|Southeast
National Park|Midwest
National Monument|Southeast
National Monument|West
National Historic Site|Northeast
National Historic Site|Southeast
National Recreation Area|West
Other|Midwest
National Park|West
National Monument|Midwest
National Historic Site|West
National Park|Northeast
National Recreation Area|Southeast
Other|Northeast
National Monument|Northeast
;
run;

ods graphics;
ods noproctitle;

*Question 1;

title "Categories of Reported Species";
title2 "in the Everglades";

proc freq data=np_species order=freq;
	tables Category / nocum plots=freqplot;
	where Species_ID contains "EVER" and Category ne
			"Vascular Plant";
run;

*Question 2;

title "Park Types by Region";

proc freq data=np_codelookup order=freq;
	table Type*Region / nocol;
	where Type not like "%Other%";
run;
title;

*The top three park types by frequency count are National
	Historic Site, National Monument, and National Park.;

title "Selected Park Types by Region";
ods graphics on;

proc freq data=np_codelookup order=freq;
	table Type*Region / nocol crosslist plots=freqplot
			(Groupby=row orient=horizontal scale=percent);
	where Type in ("National Historic Site", "National Monument,
				National Park");
	where Type not like "%Other%";
run;

*Question 3;

proc sgplot data=np_codelookup;
    where Type in ("National Historic Site",
				   "National Monument",
                   "National Park");
    hbar region / group=type seglabel
                  fillattrs=(transparency=0.5) dataskin=crisp;
    keylegend / opaque across=1 position=bottomright
                location=inside;
    xaxis grid;
run;
title;
