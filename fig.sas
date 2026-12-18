%macro fig(afstr1);
   %local revslash;
   title;footnote;
   data _null_;
      rc=filename('__xplp', "%sysfunc(pathname(work))/__xplp");
      if rc = 0 and fexist('__xplo') then rc=fdelete('__xplp');
      rc=filename('__xplp');
   run;
   /*--- Convert forward slash to backslash        ---*/
   %let revslash=%sysfunc(translate(%sysfunc(pathname(work)),'/','\'));
   /*--- call python to create the banner          ---*/
   options set=PROC_PYPATH "D:\py314\python.exe";
/*--- pesky python forced indentation              ---*/
proc python;
submit;
import sys
from pyfiglet import figlet_format
txt=figlet_format("&afstr1.", font="standard")
with open("&revslash./__xplp","w") as f: f.write(txt)
endsubmit;
run;
   /*--- write the banner to the windows clipboard ---*/
   filename __dm clipbrd ;
   data _null_;
     infile "%sysfunc(pathname(work))/__xplp" end=dne;
     file __dm;
     input;
     _infile_=translate(_infile_,"`","'");
     if _n_=1 then substr(_infile_,1,2)='/*';
     put _infile_;
     if dne then put '*/';
   run;
filename __dm clear;
%mend fig;
