# jnr-jenner-analytics-create-banners-for-your-programs
Jenner Analytics Create Banners for your Programs    
    /*---
    c:/utl/jnr-jenner-analytics-create-banners-for-your-programs.sas  
    ---*/    
                
    Jenner Analytics Create Banners for your Programs

    see
    https://github.com/rogerjdeangelis/jnr-jenner-analytics-create-banners-for-your-programs            
                
    USAGE
       %fig(roger) 
    Places this in the windows clipboard  
    /*
     _ __ ___   __ _  ___ _ __
    | `__/ _ \ / _` |/ _ \ `__|
    | | | (_) | (_| |  __/ |
    |_|  \___/ \__, |\___|_|
               |___/
    */
    Just paste it where you want it  
     
    * MACRO  ;
    * ------ ;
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
                                                             
    %fig(roger);
                                                             
    * LOG   ;
    * ----- :
    NOTE: Copyright (c) 2026 Jenner Analytics Ltd., London, England.
    NOTE: Jenner v1.5.138 (build v1.5.138+f8668602ab.20261209T111222Z)
          Licensed to Roger DeAngelis, Serial 3BF7B3E6.
    NOTE: Option VALIDVARNAME changed to UPCASE.
    NOTE: Option FORMCHAR changed to |----|+|---+=|-/\<>*.
    autoexec started  18DEC2026:15:13:46

    NOTE: DATA statement used (Total process time):
          real time           0.03 seconds
          cpu time            0.04 seconds
          

    NOTE: Library WORKX assigned path=d:/wpswrkx.
    NOTE: Library LIBRARY assigned path=d:/wpswrkx.

    NOTE: The data set WORKX.CLASS has 19 observations and 5 variables.
    NOTE: DATA statement used (Total process time):
          real time           0.02 seconds
          cpu time            0.03 seconds
          

    LOG:  18DEC2026:15:13:46

    NOTE: DATA statement used (Total process time):
          real time           0.02 seconds
          cpu time            0.03 seconds
          

    NOTE: Option SASAUTOS changed to c:/otojnr.
    autoexec completed  18DEC2026:15:13:46

    NOTE: DATA statement used (Total process time):
          real time           0.02 seconds
          cpu time            0.01 seconds
          

    1          %macro fig(afstr1);
    2             %local revslash;
    3             title;footnote;
    4             data _null_;
    5                rc=filename('__xplp', "%sysfunc(pathname(work))/__xplp");
    6                if rc = 0 and fexist('__xplo') then rc=fdelete('__xplp');
    7                rc=filename('__xplp');
    8             run;
    9             /*--- Convert forward slash to backslash        ---*/
    10            %let revslash=%sysfunc(translate(%sysfunc(pathname(work)),'/','\'));
    11            /*--- call python to create the banner          ---*/
    12            options set=PROC_PYPATH "D:\py314\python.exe";
    13         /*--- pesky python forced indentation              ---*/
    14         proc python;
    15         submit;
    16         import sys
    17         from pyfiglet import figlet_format
    18         txt=figlet_format("&afstr1.", font="standard")
    19         with open("&revslash./__xplp","w") as f: f.write(txt)
    20         endsubmit;
    21         run;
    22            /*--- write the banner to the windows clipboard ---*/
    23            filename __dm clipbrd ;
    24            data _null_;
    25              infile "%sysfunc(pathname(work))/__xplp" end=dne;
    26              file __dm;
    27              input;
    28              _infile_=translate(_infile_,"`","'");
    29              if _n_=1 then substr(_infile_,1,2)='/*';
    30              put _infile_;
    31              if dne then put '*/';
    32            run;
    33         filename __dm clear;
    34         %mend fig;
    35
    36         %fig(roger);

    NOTE: DATA statement used (Total process time):
          real time           0.02 seconds
          cpu time            0.03 seconds
          

    NOTE: Option SET changed to PROC_PYPATH D:\py314\python.exe.
    NOTE: Python initialized.
    NOTE: PROCEDURE PYTHON used (Total process time):
          real time           0.25 seconds
          

    NOTE: Fileref __DM assigned to device CLIPBRD (payload: (none)).
    NOTE: Writing to fileref __dm (D:\wpswrk\e3f7e099-9fab-4bd0-bf4d-d93d41a30655\jenner_clipbrd___DM_f4722a497d39455ba90b7a4925bb03ef.tmp)
    NOTE: Reading from file 'D:\wpswrk\e3f7e099-9fab-4bd0-bf4d-d93d41a30655/__xplp' (D:\wpswrk\e3f7e099-9fab-4bd0-bf4d-d93d41a30655/__xplp)

    NOTE: 6 records were read from the infile 'D:\wpswrk\e3f7e099-9fab-4bd0-bf4d-d93d41a30655/__xplp'.
    NOTE: DATA statement used (Total process time):
          real time           0.07 seconds
          cpu time            0.07 seconds
          

    NOTE: Fileref __DM cleared.

    * OUTPUT PASTED ;
    * ------------- ;

    /* LOOKS BETTER IN MOST EDITORS WITH LESS VERTICAL SPACING
     _ __ ___   __ _  ___ _ __
    | `__/ _ \ / _` |/ _ \ `__|
    | | | (_) | (_| |  __/ |
    |_|  \___/ \__, |\___|_|
               |___/
    */

    * END ;
    * --- ;
