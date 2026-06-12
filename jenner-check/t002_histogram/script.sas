/* Script 2 from the GTL paper — histogram of systolic BP.
   Uses sashelp.heart which ships with SAS/Jenner; no external data needed. */

proc template;
	define statgraph histogram;
    	begingraph;
			entrytitle textattrs=(size=11pt weight=bold) halign=center 'Histogram for systolic BP';
         	layout overlay / xaxisopts=(offsetmin=0.05 label="Systolic BP")
					           yaxisopts=(offsetmax=0.05 label="Frequency");
				histogram systolic / scale=count binwidth=7 fillattrs=(color=CX8A2BE2 transparency=0.3);
       		endlayout;
     	endgraph;
   end;
run;

ods listing close;
ods html body='hist.html';
ods graphics on/reset=all height=5.5in width=6.5in imagename="hist" imagefmt=png noborder ;
proc sgrender data=sashelp.heart template=histogram;
run;
ods _all_ close;
ods listing;

/* Report the row count so we can verify the data ran */
proc means data=sashelp.heart n nmiss min max mean;
  var systolic;
  title "Summary stats for sashelp.heart systolic BP";
run;
