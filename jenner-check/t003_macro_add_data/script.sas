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

%let Customer_ID=NP-20001;
%let Customer_Name=New Person;
%let City=Boston;
%let State=Massachusetts;
%let Country=USA;
%let Amount=1800;
%let Date=11DEC2021;
%let Quantity=2;


/*Add data into database*/
%macro Add_Data(Customer_ID,Customer_Name,
City,State,Country,Amount,Date,Quantity);
data data.retail_1;
    set data.retail_1 end=eof;
    output;
 
    if eof then do;	
        Customer_ID = "&Customer_ID";
        Customer_Name = "&Customer_Name";
		City = "&City";
		State = "&State";
		Country = "&Country";
		Amount= &Amount;
		Date = "&Date"d;
		Quantity = &Quantity;
       
        output;
    end;
run;
proc print data=data.retail_1;
where Customer_ID = "&Customer_ID";
run;
%mend Add_Data;



%Add_Data(Customer_ID=&Customer_ID,
Customer_Name=&Customer_Name,
City=&City,
State=&State,
Country=&Country,
Amount=&Amount,
Date=&Date,
Quantity=&Quantity);