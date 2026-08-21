/* Adapted from "proc sort and filter.sas" (huntleo5/SAS), Question 3.
   Original reads pg1.eu_occ via LIBNAME. Substituted with a small
   inline mock dataset (Geo, Country, Species, OccCount) containing
   repeated Geo/Country combinations across different species rows,
   so the original PROC SORT NODUPKEY / KEEP= / BY logic runs
   unmodified and has key-duplicates to collapse. */

data eu_occ;
	infile datalines dsd dlm='|';
	length Geo $4 Country $20 Species $30;
	input Geo $ Country $ Species $ OccCount;
	datalines;
FR|France|Castor fiber|412
FR|France|Lutra lutra|287
DE|Germany|Castor fiber|198
DE|Germany|Lutra lutra|356
FR|France|Vulpes vulpes|1204
IT|Italy|Canis lupus|89
DE|Germany|Canis lupus|142
IT|Italy|Ursus arctos|54
ES|Spain|Lynx pardinus|94
ES|Spain|Canis lupus|203
;
run;

/* Challenge */
*Question 3;

proc sort data=eu_occ
	out="countrylist"(KEEP=Geo Country)
	nodupkey;
	by Geo Country;
run;

proc print data="countrylist";
run;
