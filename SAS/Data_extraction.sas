***************************************************************
* Title: Visual function and circadian rest-activity rhythms 
*         in US older adults: The National Health and Aging Trends Study
* Journal: SLEEP
* Aim: extract sensory functions and covariate variables
* Coder: Keran Chamberlin
***************************************************************;

/*Automatically grab the directory of the currently running script*/
%let script_dir = %sysget(SAS_EXECFILEPATH);
%PUT _user_;
/*Strip the filename to leave just the folder path*/
%let proj_path = %substr(&script_dir, 1, %eval(%length(&script_dir) - %length(%sysget(SAS_EXECFILENAME))));
/*Set the active SAS working direcotry to this folder*/
x "cd &proj_path";
/*check actual work directory*/
%put %sysfunc(dlgcdir());


/*set the relative paths work perfectly based on your program's folder*/
libname ori_dat "..\Original data";
libname gen_dat "..\Generated data\sas";

/*run SAS code to generate dementia data*/
%include "NHATS_Addendum_to_Technical_Paper_5_SAS_Programming_Statements_R1-R14_Oct2025_R11.sas" /source2;

/*run each format file*/
%include ".\formats\NHATS_Round_11_Combined_PROC_FORMAT_Statement_V2.sas";
%include ".\formats\NHATS_Round_1_SP_Read_V3.sas";
%include ".\formats\NHATS_Round_5_SP_Read_V2.sas";
%include ".\formats\NHATS_Round_11_SP_Sen_Dem_Read.sas";

/*check actual work directory*/
%put %sysfunc(dlgcdir());


proc format;
value sex 0 = 'male' 1='female';
value race 0 = "white" 1 = "black" 2 = "other";
/*value bmi 0 = 'normal' 1 = 'overweight' 2 ='obese';*/
value dis 0 = 'no' 1 = 'yes';
run;

proc sql;
create table gen_dat.r11_general as
select spid, w11anfinwgt0,w11varunit, w11varstrat, r5dgender, 
     case when r5dgender = 1 then 0
	      when r5dgender = 2 then 1
		  else . end as gender format=sex.,
     rl5dracehisp, 
     case when rl5dracehisp = 1 then 0
	      when rl5dracehisp = 2 then 1
		  when rl5dracehisp >2 then 2
		  else . end as race format=race.,r11dresid,/*residential care status-- "desease"*/
     dmds11dintvl,/*month between last int and the current int (or date of death)*/
	 case when hw11currweigh <0 then .
	      else hw11currweigh end as hw11_weigh,
	 case when hw11howtallft <0 then .
	      else hw11howtallft end as hw11_tallft,
	 case when hw11howtallin <0 then .
	      else hw11howtallin end as hw11_tallin,
     hw11currweigh,hw11howtallft, hw11howtallin,
     case when hw11currweigh>=0 & hw11howtallft>=0 & hw11howtallin>=0 
                 then (hw11currweigh/2.205)/(((hw11howtallft*12+ hw11howtallin)/39.37)**2)
		  else . end as r11_bmi,
	 case when calculated r11_bmi <25 & calculated r11_bmi>.z then 0
	      when calculated r11_bmi>=25 & calculated r11_bmi<30 then 1
		  when calculated r11_bmi>=30 then 2
		  else . end as r11_bmicat,
	case when hc11health =1 | hc11health =2 then 0
	     when hc11health =3 then 1
		 when hc11health =4 | hc11health =5 then 2
		 else . end as r11_selfh,
     hc11depresan1, hc11depresan2, /*depression*/
	 case when hc11depresan1>0 & hc11depresan2>0 then hc11depresan1 + hc11depresan2 - 2 
          else . end as r11_phq2_score,
	 case when calculated r11_phq2_score<3 & calculated r11_phq2_score>.z then 0
	      when calculated r11_phq2_score>=3 then 1
		  else . end as r11_depr,
	     hc11depresan3, hc11depresan4, /*anxiety*/
	 case when hc11depresan3>0 & hc11depresan4>0 then hc11depresan3 + hc11depresan4 - 2 
          else . end as r11_gad2_score,
	 case when calculated r11_gad2_score<3 & calculated r11_gad2_score>.z then 0
	      when calculated r11_gad2_score>=3 then 1
		  else . end as r11anxiety,
	 hh11dlvngarrg, /*live situation*/
	 md11canewlker, /*used cane walker whlchair*/
     mo11insdwalkr, mo11insdwlchr, mo11insdsctr,
	 hc11brokebon1,
	 case when hc11brokebon1 = 2 then 0
	      when hc11brokebon1 = 1 then 1
		  else . end as r11_broken_hip,
	 hc11brokebon2,
	 case when hc11brokebon2 = 2 then 0
	      when hc11brokebon2 = 1 then 1
		  else . end as r11_broken_other,
	 hc11disescn4,
	 case when hc11disescn4=2 then 0
	      when hc11disescn4=1 then 1
		  when hc11disescn4=7 then 1
		  else . end as r11_art, /*arthritis*/
	 hc11disescn5,
	 case when hc11disescn5=2 then 0
	      when hc11disescn5=1 then 1
		  when hc11disescn5=7 then 1
		  else . end as r11_ost, /*ost*/
     hc11disescn3,
	 case when hc11disescn3 =2 then 0
	      when hc11disescn3=1 then 1
		  when hc11disescn3=7 then 1
		  else . end as r11_hbp, /*hypertension*/
     hc11disescn6,
	 case when hc11disescn6=2 then 0
	      when hc11disescn6=1 then 1
		  when hc11disescn6=7 then 1
          else . end as r11_diab,  /*diabetes*/
	 hc11disescn1,
	 case when hc11disescn1=2 then 0
	      when hc11disescn1=1 then 1
		  when hc11disescn1=7 then 1
          else . end as r11_hf, /*heart attack*/
	 hc11disescn2,
	 case when hc11disescn2=2 then 0
	      when hc11disescn2=1 then 1
		  when hc11disescn2=7 then 1
          else . end as r11_hd,  /*heart disease*/
	 hc11disescn8,
	 case when hc11disescn8=2 then 0
	      when hc11disescn8=1 then 1
		  when hc11disescn8=7 then 1
          else . end as r11_stroke,  /*stroke-- need revise*/
	 hc11disescn7,
	 case when hc11disescn7=2 then 0
	      when hc11disescn7=1 then 1
		  when hc11disescn7=7 then 1
          else . end as r11_ld,  /*lung disease*/
	 hc11disescn9,
	 case when hc11disescn9=2 then 0
	      when hc11disescn9=1 then 1
		  when hc11disescn9=7 then 1
          else . end as r11_dem,  /*dementia-ever*/
	 hc11disescn10,
	 case when hc11disescn10=2 then 0
	      when hc11disescn10=1 then 1
		  when hc11disescn10=7 then 1
          else . end as r11_cancer  /*cancer*/
from ori_dat.NHATS_Round_11_SP_File_V2;
quit;

* get education from R1 and R5;
proc sql;
create table educ as
select a.spid, b.el1higstschl, c.el5higstschl,
case when b.el1higstschl in (1,2,3,4) then 0
     when b.el1higstschl in (5,6) then 1
	 when b.el1higstschl in (7,8,9) then 2
	 else . end as educ_r1,
case when c.el5higstschl in (1,2,3,4) then 0
     when c.el5higstschl in (5,6) then 1
	 when c.el5higstschl in (7,8,9) then 2
	 else . end as educ_r5

from ori_dat.NHATS_Round_11_SP_File_V2 a left join ori_dat.NHATS_Round_1_SP_File b on a.spid=b.spid
                                     left join ori_dat.NHATS_Round_5_SP_File_v2 c on a.spid=c.spid;
quit;


data gen_dat.educ;
set educ;
if educ_r5>.z then educ=educ_r5;
else if educ_r1>.z then educ=educ_r1;
else educ = .;
run;

proc freq data=gen_dat.educ;
table el1higstschl;
table el5higstschl;
table educ_r1*educ_r5/MISSING LIST;
table educ/MISSING;
run;

* get smoke from R1 and R5;
proc sql;
create table gen_dat.r11_smoke as
select a.spid, a.sd11smokesnow, a.sd11numcigday,
       b.sd1smokedreg, b.sd1smokesnow,b.sd1numcigday,
	   c.sd5smokedreg, c.sd5smokesnow,c.sd5numcigday,
case when a.sd11smokesnow = 1 | c.sd5smokesnow =1 | c.sd5smokedreg=1 | b.sd1smokesnow =1 | b.sd1smokedreg =1 then 1
     when b.sd1smokedreg<0 & c.sd5smokedreg<0 then .
	 else 0 end as r11_eversmoke

from ori_dat.NHATS_Round_11_SP_File_V2 a left join ori_dat.NHATS_Round_1_SP_File b on a.spid=b.spid
                                     left join ori_dat.NHATS_Round_5_SP_File_v2 c on a.spid=c.spid;
quit;

* sensory info;
proc sql;
create table gen_dat.r11_sense as
select a.spid, b.hb11dbpta, b.hb11dwpta, b.hb11dbetterear, b.hb11dbptam,/*Pure-tone average*/
       b.hb11hear,
       b.hb11heardev,b.hb11heardevtype, /*hear device*/
       b.vb11ddistance, b.vb11dnear, b.vb11dcontrast, /*three vision tasks*/
       b.vb11ddistancem,b.vb11dnearm,b.vb11dcontrastm, 
	   case when b.hb11dbpta<26 & b.hb11dbpta>0 then 0
	        when b.hb11dbpta>=26 & b.hb11dbpta<=40 then 1
			when b.hb11dbpta>40 & b.hb11dbpta<=60 then 2
			when b.hb11dbpta>60 & b.hb11dbpta<=80 then 3
			when b.hb11dbpta>80 then 4
			else . end as r11_hearing_loss1,
	   case when b.hb11dbpta<20 & b.hb11dbpta>0 then 0
	        when b.hb11dbpta>=20 & b.hb11dbpta<=40 then 1
			when b.hb11dbpta>40 & b.hb11dbpta<=60 then 2
			when b.hb11dbpta>60 & b.hb11dbpta<=80 then 3
			when b.hb11dbpta>80 then 4
			else . end as r11_hearing_loss2,
	   case when b.vb11ddistance<=0.3 & b.vb11ddistance>-0.5 then 0
	        when b.vb11ddistance>0.3 & b.vb11ddistance<0.48 then 1
			when b.vb11ddistance>=0.48 & b.vb11ddistance<1 then 2
			when b.vb11ddistance>=1 & b.vb11ddistance<1.3 then 3
			when b.vb11ddistance>=1.3 then 4
			else . end as r11_vdistance,
	   case when b.vb11dnear<=0.3 & b.vb11dnear>-0.5 then 0
	        when b.vb11dnear>0.3 then 1
			else . end as r11_vnear,
	   case when b.vb11dcontrast>=1.37 then 0
	        when b.vb11dcontrast<1.37 & b.vb11dcontrast>0 then 1
			else . end as r11_vcontrast
from ori_dat.NHATS_Round_11_SP_File_V2 a left join ori_dat.NHATS_Round_11_Tab_Act_File b on a.spid=b.spid
;
quit;

proc freq data = gen_dat.r11_sense;
table hb11dbpta/missing;
table r11_hearing_loss1* hb11hear/missing;
table r11_hearing_loss1*hb11heardev/missing;
table r11_hearing_loss1*hb11heardevtype/missing;
table hb11heardev*hb11heardevtype/missing;
table r11_vcontrast/missing;
run;

* check values;
proc freq data = gen_dat.r11_sense;
table vb11ddistance/missing;  /* has - eligible values */
table vb11dnear/missing;
table vb11dcontrast/missing;
run;

* physical function and sleep difficulties--added in R1;
proc sql;
create table gen_dat.r11_added as
select spid, 
case when hc11aslep30mn <0 then .
     else hc11aslep30mn end as fall_asleep_r11,
case when hc11trbfalbck<0 then .
     else hc11trbfalbck end as fall_back_sleep_r11,
pe11wlkdsself, /*can?*/
wa11rsn31wkc, wa11rsn21wkc, wa11rsn11wkc, /*unsafe*/
wa11wlkc1rslt, /*complete the walk?*/
wa11wlkc1secs, wa11wlk1hndr, wa11wlkc2secs, wa11wlk2hndr /*duration of the walk*/
from ori_dat.NHATS_Round_11_SP_File_V2;
quit;


* physical activity measure;
data gen_dat.r11_accel_summ;
set ori_dat.NHATS_R11_Accel_Summ_File_V2;
keep spid ag11dnumdays ag11dnumdaysval ag11dnummin ag11dtac ag11dltac ag11dastp ag11dsatp
       ag11dminact ag11dminnon ag11dactnum ag11dnonnum ag11dactlen ag11dnonlen ag11dmax10
       ag11dmax30 ag11dmax60 w11agfinwgt0 w11agvarstrat w11agvarunit w11agfinwgt:;
run;

* r11: age;
proc sql;
create table gen_dat.r11_age as
select spid, r11dintvwrage
from ori_dat.NHATS_Round_11_SP_Sen_Dem_File;
quit;

* dementia;
proc sql;
create table gen_dat.r11_cognition as
select spid, r11date_prvp as r11_ori, r11clock_scorer as r11_exe, r11wordrecall0_20 as r11_mem,
r11domain65, r11clock65 as r11d_exe, r11word65 as r11d_mem, r11datena65 as r11d_ori,
case when r11demclas =3 then 0
     when r11demclas =2 | r11demclas=1 then 1
	 else . end as r11_dem
from gen_dat.round11_dem;
quit;

* Further extract information from generated dataset;
* The only needed data that was not included is accel--circadian rhythm related variables;
proc sql;
create table gen_dat.combine_r11 as
select a.spid, a.w11anfinwgt0,a.w11varunit, a.w11varstrat,a.gender,a.race,a.r11dresid,a.hw11_weigh, a.hw11_tallft, a.hw11_tallin,
       a.r11_bmi,a.r11_bmicat,a.r11_depr,a.r11anxiety,a.r11_hbp,a.r11_diab,
       a.r11_hf,a.r11_hd,a.r11_stroke,a.r11_ld,a.r11_dem, a.r11_cancer,a.r11_art,a.r11_ost,
	   a.r11_broken_hip,a.r11_broken_other,
	   case when a.r11dresid = 6 then 1
	   else 0 end as r11_death,
	   case when a.dmds11dintvl <0 then .
	   else a.dmds11dintvl end as r11_flmonth,
	   case when age.r11dintvwrage>0 then age.r11dintvwrage
       else . end as r11_age,
	   case when a.hh11dlvngarrg>0 then a.hh11dlvngarrg
	   else . end as r11_livearrg,a.md11canewlker,
	   case when a.md11canewlker =2 then 0
	   when a.md11canewlker=1 then 1
	   else . end as r11_walker,
       a.mo11insdwalkr,a.mo11insdwlchr,a.mo11insdsctr,
	   b.educ,
	   c.r11_eversmoke,
       case when added.fall_asleep_r11 in (1,2) | added.fall_back_sleep_r11 in (1,2) then 1
	        when added.fall_asleep_r11 <=.z & added.fall_asleep_r11 <=.z then .
			else 0 end as sleep_diff_r11,
	   case when added.wa11wlkc1secs>=0 & added.wa11wlk1hndr>=0 then added.wa11wlkc1secs + added.wa11wlk1hndr/100 
	        else . end as gait_speed1_r11,
	   case when added.wa11wlkc2secs>=0 & added.wa11wlk2hndr>=0 then added.wa11wlkc2secs + added.wa11wlk2hndr/100 
	        else . end as gait_speed2_r11,
	   max(calculated gait_speed1_r11, calculated gait_speed2_r11) as gait_speed_r11,
	   case when a.mo11insdwalkr = 1 | a.mo11insdwlchr = 1 | a.mo11insdsctr = 1 then 1
	        when added.pe11wlkdsself = 2 then 1
			when added.wa11rsn11wkc = 1 | added.wa11rsn21wkc = 1| added.wa11rsn31wkc = 1 then 1
			when added.wa11wlkc1rslt in (2, 3) then 1
			when a.gender = 1 & 0<(hw11howtallft*12+ hw11howtallin)/39.37 <=1.59 & 0<=calculated gait_speed_r11<0.35 then 1
			when a.gender = 1 & (hw11howtallft*12+ hw11howtallin)/39.37 >1.59 & 0<=calculated gait_speed_r11<0.45 then 1
			when a.gender = 0 & 0<(hw11howtallft*12+ hw11howtallin)/39.37 <=1.73 & 0<=calculated gait_speed_r11<0.50 then 1
			when a.gender = 0 & (hw11howtallft*12+ hw11howtallin)/39.37 >1.73 & 0<=calculated gait_speed_r11<0.58 then 1
			when a.mo11insdwalkr <0 & a.mo11insdwlchr<0 & a.mo11insdsctr<0 & added.pe11wlkdsself<0 & added.wa11rsn11wkc<0 & 
			     added.wa11rsn21wkc<0 & added.wa11rsn31wkc<0 & added.wa11wlkc1rslt<0 then .
			else 0 end as slow_gait_r11,
	   case when d.hb11dbpta > 0 then d.hb11dbpta
	   else . end as pta,
	   d.r11_hearing_loss1,d.r11_hearing_loss2,
	   case when d.hb11heardev > 0 then d.hb11heardev
	   else . end as heardev,
	   d.vb11ddistance, d.vb11dnear,d.vb11dcontrast,
	   case when d.vb11ddistance >-0.5 then d.vb11ddistance
	   else . end as r11cont_vdist,
	   case when d.vb11dnear >-0.5 then d.vb11dnear
	   else . end as r11cont_vnear,
	   case when d.vb11dcontrast >0 then d.vb11dcontrast
	   else . end as r11cont_vcontrast,
	   d.r11_vdistance,d.r11_vnear,d.r11_vcontrast,
	   f.ag11dnumdaysval as r11_agday_no_216,
	   f.ag11dnummin as r11_agday_min,
	   f.ag11dtac as r11_total,
	   f.ag11dltac as r11_totall,
	   f.ag11dminact as r11_actmin, f.w11agfinwgt0 as r11_accl_w,f.w11agvarstrat as r11_accl_strat, f.w11agvarunit as r11_accl_unit,
	   case when f.ag11dastp < 0 then .
       else f.ag11dastp end as r11_astp,
	   F.ag11dminnon as r11_nightmin,
	   cog.r11_ori, cog.r11_exe,cog.r11_mem,cog.r11domain65,cog.r11_dem as r11_cog

from gen_dat.r11_general a left join gen_dat.r11_age age on a.spid=age.spid
                          left join gen_dat.educ b on a.spid=b.spid
                          left join gen_dat.r11_smoke c on a.spid=c.spid
						  left join gen_dat.r11_added added on a.spid=added.spid
						  left join gen_dat.r11_sense d on a.spid=d.spid
						  left join gen_dat.r11_cognition cog on a.spid=cog.spid
						  left join gen_dat.r11_accel_summ f on a.spid=f.spid;
quit;

proc freq data= gen_dat.combine_r11;
table slow_gait_r11;
run;
proc means data=gen_dat.combine_r11;
var gait_speed_r11;
run;

* export datasets as CSV for later analyses;
proc export data=gen_dat.combine_r11 outfile="..\csv\combine_r11.csv"
dbms=csv;
run;

proc export data=gen_dat.r11_accel_summ outfile="..\csv\r11_accel_summ.csv"
dbms=csv replace;
run;

