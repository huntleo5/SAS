/* Adapted from "proc sort and filter.sas" (huntleo5/SAS), Question 1.
   Original reads pg1.np_summary via LIBNAME. Substituted with a small
   inline mock dataset carrying the same columns (Type, Reg, DayVisits)
   so the original PROC SORT BY + WHERE logic runs unmodified. */

data np_summary;
	infile datalines dsd dlm='|';
	length Type $4 Reg $12;
	input Type $ Reg $ DayVisits;
	datalines;
NP|Southeast|125000
NP|Midwest|98000
NP|West|210000
NP|Northeast|76000
NHS|Southeast|41000
NP|Southeast|63000
NM|West|29000
NP|Midwest|142000
NP|West|187000
NP|Northeast|54000
;
run;

/* Level 1 */
*Question 1;
proc sort data=np_summary out="np_sort";
	by Reg descending DayVisits;
	where Type = "NP";
run;

proc print data="np_sort";
run;
