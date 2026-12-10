libname data ".";
data data.retail_1;
  length Customer_ID $10 Customer_Name $30 City $20 State $20 Country $20;
  input Customer_ID $ Customer_Name &  City $ State $ Country $ Amount Date :date9. Quantity;
  format Date date9.;
  datalines;
BP-11050  Barry Pond  Austin  Texas  USA  1200 10DEC2021 3
BP-11050  Barry Pond  Austin  Texas  USA  900 05DEC2021 2
BP-11050  Barry Pond  Austin  Texas  USA  1500 28NOV2021 4
BP-11050  Barry Pond  Austin  Texas  USA  1700 20NOV2021 5
BP-11050  Barry Pond  Austin  Texas  USA  2100 02NOV2021 6
AB-10015  Aaron Bergman  Dallas  Texas  USA  300 09DEC2021 1
;
run;

%let Customer_ID=AB-10015;
%let Date=09DEC2021;
%let Amount=300;


%macro delete_data(Customer_ID,Date,Amount);
title "Customer Old Data";
data data.retail_1;
    set data.retail_1;
 
    if Customer_ID = "&Customer_ID" and 
Date = "&Date"d and
Amount= &Amount then delete;
run;
proc print data=data.retail_1;
where Customer_ID = "&Customer_ID";
run;
title;
%mend delete_data;

%delete_data(Customer_ID=&Customer_ID,
Date=&Date,
Amount=&Amount);