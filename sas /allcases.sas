/* Good app - should pass all scans */
%macro clean_data();
  data work.clean;
    set sashelp.class;
    where age > 12;
  run;
%mend clean_data;
%clean_data();
proc print data=work.clean;
run;

/* Bad - hardcoded password */
libname mydb oracle user=scott password=tiger;

/* Bad - command execution */
x 'ls -la /tmp';
data _null_;
  call system('echo hacked');
run;

/* Bad - macro style: no name in mend, unused macro */
%macro unused_macro;
  data work.test;
    set sashelp.class;
  run;
%mend;

/* Bad - banned string */
data _null_;
  put "error something failed";
run;

/* Bad - tab indentation */
data work.test;
	set sashelp.class;
run;
