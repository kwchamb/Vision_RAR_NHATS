/* NHATS_Round_11_SP_Sen_Dem_Read.SAS */

/* Section #1 - Creating the Formats */

PROC FORMAT ;
    VALUE RFDK_YN
     1 = ' 1 Yes'
     2 = ' 2 No'
    -7 = '-7 RF'
    -8 = '-8 DK'
    -1 = '-1 Inapplicable'
    -9 = '-9 Missing';
    VALUE RFDK_F
    -7 = '-7 RF'
    -8 = '-8 DK'
    -1 = '-1 Inapplicable'
    -9 = '-9 Missing';
	  VALUE W200038W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 JANUARY"
    2 = "2 FEBRUARY"
    3 = "3 MARCH"
    4 = "4 APRIL"
    5 = "5 MAY"
    6 = "6 JUNE"
    7 = "7 JULY"
    8 = "8 AUGUST"
    9 = "9 SEPTEMBER"
    10 = "10 OCTOBER"
    11 = "11 NOVEMBER"
    12 = "12 DECEMBER"  ;
run;
/* Section #2 - Input statement with variable name and location on the .txt file  
		Reminder - change [PATH] to reflect your file locations       */
Data SP_SENS;
INFILE  ".\formats\NHATS_Round_11_SP_Sen_Dem_File.txt"
LRECL=58 ;
INPUT @1 spid 8.
@9 r5dbirthmth 2.
@11 r5dbirthyr 4.
@15 r11dintvwrage 3.
@18 pd11mthdied 2.
@20 pd11yrdied 4.
@24 r11ddeathage 3.
@27 hc11cancerty2 2.
@29 hc11cancerty3 2.
@31 hc11cancerty4 2.
@33 hc11cancerty5 2.
@35 hc11cancerty6 2.
@37 hc11cancerty7 2.
@39 hc11cancerty8 2.
@41 hh11mthendmar 2.
@43 hh11modob 2.
@45 hh11dmodoball 2.
@47 hh11yrdob 4.
@51 hh11dyrdoball 4.
@55 hh11spageall 4.;

/* Section #3 - format assignment statement   */
	format 	r5dbirthyr r11dintvwrage pd11yrdied r11ddeathage hh11yrdob hh11dyrdoball hh11spageall  RFDK_F.
			hc11cancerty2 hc11cancerty3 hc11cancerty4 hc11cancerty5 hc11cancerty6 hc11cancerty7 hc11cancerty8 RFDK_YN.
			r5dbirthmth pd11mthdied hh11mthendmar hh11modob hh11dmodoball W200038W.;

/* Section #4 - Label assignment statement   */
label spid="NHATS SAMPLED PERSON ID"
r5dbirthmth="R5 D BIRTH MONTH OF SP"
r5dbirthyr="R5 D BIRTH YEAR OF SP"
r11dintvwrage="R11 D AGE OF SP AT INTERVIEW"
pd11mthdied="R11 PD2A MONTH DIED"
pd11yrdied="R11 PD2B YEAR DIED"
r11ddeathage="R11 D AGE OF SP AT DEATH"
hc11cancerty2="R11 HC3 SP HAD BREAST CANCER"
hc11cancerty3="R11 HC3 SP HAD PROSTATE CANCER"
hc11cancerty4="R11 HC3 SP HAD BLADDER CANCER"
hc11cancerty5="R11 HC3 SP HAD CRV OVRN UTRN CNCR "
hc11cancerty6="R11 HC3 SP HAD COLON CANCER"
hc11cancerty7="R11 HC3 SP HAD KIDNEY CANCER"
hc11cancerty8="R11 HC3 SP HAD OTHER CANCER"
hh11mthendmar="R11 HH2A MTH MARR END OR SPS PASS"
hh11modob="R11 HH6A NEW R11 SPOU PART MO DOB"
hh11dmodoball="R11 D MONTH DOB OF SPOU PAR UPDATE AND NEW"
hh11yrdob="R11 HH6C NEW R11 SPOU PART YR DOB"
hh11dyrdoball="R11 D YEAR DOB OF SPOU PAR UPDATE AND NEW"
hh11spageall="R11 SPOU PAR AGE UPDATE AND NEW";

run;


