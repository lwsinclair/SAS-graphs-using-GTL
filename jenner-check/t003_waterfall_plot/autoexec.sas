options obs=100;

/* Mock inline data substituting Input_data.xlsx sheet "7.Waterfallplot"
   Columns: subjid (subject ID label), pchg (% change in tumor size),
            response (CR/PR/SD/PD), marker (value for ongoing arrow marker) */
data wf2;
  length subjid $5 response $3;
  input subjid $ pchg response $ marker;
  datalines;
S001  -85 CR  .
S002  -72 PR  .
S003  -61 PR  .
S004  -55 PR  .
S005  -48 PR  .
S006  -40 PR  .
S007  -35 SD  .
S008  -28 SD  .
S009  -20 SD  .
S010  -15 SD  .
S011  -10 SD  .
S012    2 SD  .
S013   10 SD  .
S014   18 SD  .
S015   22 PD  22
S016   35 PD  35
S017   48 PD  48
S018   65 PD  65
;
run;

proc sort data=wf2;
  by descending pchg;
run;
