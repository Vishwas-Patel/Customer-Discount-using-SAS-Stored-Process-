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

%let Customer_ID=BP-11050;
%let Customer_Name=Barry Pond;

/*find customer*/
%macro find(Customer_ID,Customer_Name);
title "Customer Details";
proc print data=data.retail_1;
where Customer_ID like "&Customer_ID%" or Customer_Name like "&Customer_Name%";
run;
title;
%mend find;
%find(Customer_ID=&Customer_ID,
Customer_Name=&Customer_Name);

