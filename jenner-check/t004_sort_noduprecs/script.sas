/* Adapted from "proc sort and filter.sas" (huntleo5/SAS), Question 2.
   Original reads pg1.np_largeparks via LIBNAME. Substituted with a
   small inline mock dataset (Park, State, Acres) containing a few
   exact-duplicate rows so the original PROC SORT NODUPRECS / DUPOUT /
   BY _ALL_ logic runs unmodified and has duplicates to remove. */

data np_largeparks;
	infile datalines dsd dlm='|';
	length Park $24 State $2;
	input Park $ State $ Acres;
	datalines;
Death Valley|CA|3373063
Yellowstone|WY|2219791
Wrangell-St Elias|AK|8323148
Death Valley|CA|3373063
Everglades|FL|1508538
Yellowstone|WY|2219791
Denali|AK|4740912
Everglades|FL|1508538
Glacier Bay|AK|3223384
;
run;

/* Level 2 */
*Question 2;

proc sort data=np_largeparks
	out="park_clean"
	noduprecs
	dupout="park_dups";
	by _all_;
run;

proc print data="park_clean";
run;

proc print data="park_dups";
run;
