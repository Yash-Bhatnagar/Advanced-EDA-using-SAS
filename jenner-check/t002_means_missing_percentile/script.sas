*Checking if any variables have missing values?;
*(data step below loads a stratified sample of the repo's Life+Insurance+Dataset.csv
 inline, in place of the original PROC IMPORT off /folders/myfolders/GP week 4/...);
data insData;
	infile datalines dsd dlm=' ' truncover;
	input CustID Mobile_num Churn Age Payment_Period :$20. Product :$20. Cust_Tenure
	      EducationField :$20. Gender :$10. Overall_cust_satisfation_score
	      Cust_Designation :$20. CC_Satisfation_score Cust_MaritalStatus :$10.
	      Cust_Income Agent_Tenure Complaint YTD_contact_cnt Due_date_day_cnt
	      Existing_policy_count Miss_due_date_cnt;
	datalines;
14524 9952180503 0 56 Yearly Traditional 8 Statistics Male 4 Executive 3 Married 18774 1 0 18 7 6 0
15243 9890616032 0 32 Yearly Traditional 24 CA Female 3 Manager 1 Married 21731 8 0 19 10 9 2
14217 9955087311 0 38 Yearly Pure_Term_Plan 14 Marketing_Diploma Male 2 Manager 4 Married 20189 2 0 20 6 4 2
10254 9926562806 0 37 Yearly Traditional 11 Statistics Female 4 Manager 5 Single 21545 3 1 18 10 5 1
12033 9903258452 1 37 Yearly Traditional 1 Other Male 2 Executive 1 Single 17686 1 1 18 10 1 9
11696 9887135177 0 30 Yearly Traditional 8 Statistics Male 2 Executive 1 Married 17177 3 0 22 7 3 2
14845 9874536218 0 55 Yearly Traditional 16 Statistics Male 3 Senior_Manager 4 Married 26648 2 0 31 14 15 0
14446 9895303361 0 31 Yearly Traditional 13 CA Female 3 Executive 3 Married 18645 2 0 18 7 9 0
10914 9880055070 1 35 Yearly Pure_Term_Plan 8 Marketing_Diploma Female 2 VP 4 Single 33824 2 1 21 26 14 2
13822 9892618243 0 32 Monthly Traditional 11 Statistics Female 2 Manager 3 Single 20998 5 1 20 11 10 1
10251 9918090865 1 27 Monthly Traditional 3 CA Male 3 Senior_Manager 3 Married 25048 6 0 16 17 13 8
15337 9888315961 0 44 Yearly Pure_Term_Plan 23 Marketing_Diploma Female 2 Senior_Manager 1 Single 26231 4 0 20 24 8 0
10244 9871878630 0 60 Yearly Traditional 7 Engineer Male 3 Manager 2 Married 18319 1 0 22 9 7 0
12223 9880365702 1 38 Yearly Traditional 10 Statistics Female 1 Executive 5 Single 17743 1 0 21 18 15 10
12504 9903144937 1 30 Monthly Traditional 2 Statistics Female 2 Senior_Manager 4 Single 22446 1 0 16 10 6 8
11440 9920577174 0 37 Yearly Pure_Term_Plan 12 CA Female 4 Senior_Manager 1 Married 22644 0 0 24 10 11 1
13166 9866156745 0 47 Yearly Traditional 17 Statistics Male 5 Executive 2 Divorced 18177 4 0 23 8 13 1
14109 9861723446 0 60 Monthly Traditional 25 Engineer Female 5 Executive 1 Single 19760 2 1 19 7 12 1
11172 9940223698 1 25 Yearly Traditional 1 Statistics Male 3 Executive 5 Single 17166 3 1 19 10 3 9
10998 9930708742 1 29 Yearly Traditional 7 Statistics Female 1 Executive 3 Single 17394 1 1 18 8 5 5
10653 9914987387 0 50 Quarterly Pure_Term_Plan 20 CA Male 3 Senior_Manager 4 Single 22642 1 1 18 10 9 1
10226 9924699472 0 33 Yearly Traditional 15 Statistics Male 3 Executive 2 Divorced 17177 3 0 22 7 2 0
11592 9916549433 0 35 Quarterly Pure_Term_Plan 6 Marketing_Diploma Male 4 Manager 4 Married 21146 0 0 18 8 15 0
15209 9873791777 1 22 Yearly Traditional 7 CA Male 1 Executive 4 Single 18313 5 1 26 6 2 3
10695 9894241913 0 51 Yearly Traditional 12 Statistics Female 3 Manager 2 Single 21949 0 0 19 6 10 0
;
run;

proc means data=insData nmiss;
run;
*Ans--No missing values found in the source data, therefore no treatment needed;


*Checking the summary and percentile distribution of all numerical variables for churners and non-churners;

*For ease of code we will use var_num variable to represent numerical values present in the dataset;
%let var_num = age Cust_Tenure Overall_cust_satisfation_score CC_Satisfation_score Cust_income Agent_Tenure YTD_contact_cnt Due_date_day_cnt Existing_policy_count Miss_due_date_cnt;

*Better way to get the summary along with percentile distribution;
proc means data=insData n nmiss min p1 p5 p10 p25 p50 p75 p90 p95 p99 max;
	var &var_num;
	title 'Percentile Distribution and Summary';
run;

proc means data=insData n nmiss min p1 p5 p10 p25 p50 p75 p90 p95 p99 max;
	var &var_num;
	where churn = 1;
	title 'Percentile Distribution and Summary for CHURNERS';
run;

proc means data=insData n nmiss min p1 p5 p10 p25 p50 p75 p90 p95 p99 max;
	var &var_num;
	where churn = 0;
	title 'Percentile Distribution and Summary for NON-CHURNERS';
run;
