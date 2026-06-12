proc template;
	define statgraph waterfall;
		begingraph;
			entrytitle "Best % change in tumor size from baseline";
			layout overlay/xaxisopts=(label = "Subject" type=discrete)
									yaxisopts=(label = "Best % change in tumor size from baseline"
										linearopts=(tickvaluepriority=true tickvaluesequence=(start=-100 end=100 increment=20)));
				referenceline y=20 / lineattrs=(thickness=1.5);
				referenceline y=-30 / lineattrs=(thickness=1.5);
				barchart x=subjid y=pchg / group=response barlabelattrs=(size=6pt) barwidth=0.25 name="BAR";
				discreteLegend "BAR" / across=2 autoalign=(topright) location=inside titleattrs=(size=10pt)
							valueattrs=(size=8pt) border=true borderattrs=(color=black) title="Response";
			endlayout;
		endgraph;
	end;
run;

ods listing close;
ods html body='waterfall.html';
ods graphics on/reset=all height=5.5in width=6in imagename="waterfall" imagefmt=png noborder;
proc sgrender data=wf2 template=waterfall;
run;
ods _all_ close;
ods listing;

proc freq data=wf2;
  tables response;
  title "Response category counts for waterfall plot";
run;
