/*==============================================================================
DO FILE NAME:			PF_WP2_obj1_Jul26
PROJECT:				Pharmacy First WP2
AUTHOR:					A Taylor							
DESCRIPTION OF FILE:	analysis for Objective 1
DATASETS USED:			output/pf_consultations_by_month.csv
OUTPUT: 		    	logfiles, printed to folder $Logdir
					
==============================================================================*/

*Set and display filepaths
global projectdir `c(pwd)'
di "$projectdir"

/*
capture mkdir "$projectdir/output/data"
capture mkdir "$projectdir/output/tables"
capture mkdir "$projectdir/output/figures"
*/

*Set and display log filepaths - logdir is set but not used
global logdir "$projectdir/logs"
di "$logdir"

*Close any log file
cap log close
*Open a log file
log using "output/PF_WP2_P2_obj1_totals.log", replace


*Load data for obj1 analysis, and save a copy dta
cd "$projectdir"
import delimited "output/dataset_patients_obj1_numerator.csv", clear
*import delimited "output/dataset_patients_combined.csv", clear
save "output/PF WP2 P2 dummy patient raw data updates Aug26.dta", replace



preserve

contract pf_cons_general, freq(count) percent(percentage) nomiss
export delimited using "output/pf_cons_general.csv", replace

restore


*Consultations are counted by identifying events with these codes and calculating the number of distinct consultation IDs. Multiple condition-specific PF codes recorded within the same consultation are counted as a single consultation.

tostring index_date, replace
generate index_date_stata = date(index_date, "YMD")
**generate index_date_stata = daily(index_date, "DMY")

*generate index_date_stata = date(index_date, "YMD")
format index_date_stata %td
*create variable for all PF conditions added together (consultation level)
gen num_pf_cons_all=num_pf_cons_uti +num_pf_cons_sinusitis +num_pf_cons_ibite +num_pf_cons_otitismedia +num_pf_cons_sorethroat +num_pf_cons_shingles +num_pf_cons_impetigo

gen index_date2 = index_date_stata
format index_date2 %tdmon_yy

gen age_group=""
replace age_group= "0_to_19" if age>=0 & age<=19 
replace age_group= "20_to_39" if age>=20 & age<=39 
replace age_group= "40_to_59" if age>=40 & age<=59 
replace age_group= "60_to_79" if age>=60 & age<=79 
replace age_group= "80_and_over" if age>=80

set linesize 255


replace inc_pt_otitis_media="1" if inc_pt_otitis_media=="T"
replace inc_pt_otitis_media="0" if inc_pt_otitis_media=="F"

replace inc_pt_sinusitis="1" if inc_pt_sinusitis =="T"
replace inc_pt_sinusitis="0" if inc_pt_sinusitis =="F"

replace inc_pt_sore_throat="1" if inc_pt_sore_throat =="T"
replace inc_pt_sore_throat="0" if inc_pt_sore_throat =="F"

replace inc_pt_insect_bites="1" if inc_pt_insect_bites =="T"
replace inc_pt_insect_bites="0" if inc_pt_insect_bites =="F"

replace inc_pt_shingles="1" if inc_pt_shingles =="T"
replace inc_pt_shingles="0" if inc_pt_shingles =="F"

replace inc_pt_impetigo="1" if inc_pt_impetigo =="T"
replace inc_pt_impetigo="0" if inc_pt_impetigo =="F"

replace inc_pt_uuti="1" if inc_pt_uuti =="T"
replace inc_pt_uuti="0" if inc_pt_uuti =="F"

replace inc_pt_all_eligible="1" if inc_pt_all_eligible =="T"
replace inc_pt_all_eligible="0" if inc_pt_all_eligible =="F"

destring inc_pt_otitis_media inc_pt_sinusitis inc_pt_sore_throat inc_pt_insect_bites inc_pt_shingles inc_pt_impetigo inc_pt_uuti inc_pt_all_eligible, replace    

*group ethnicity
*White=Other White	10, White British	12, White Irish	13
*Mixed=Other Mixed	8, White and African	14, White and Asian	15, White and Caribbean	16
*Asian or Asian British=Bangladeshi	3, Indian	6, Other South Asian	9, Pakistani	11
*-Black or Black British=African	1, Caribbean	4, Other Black	7
*Chinese or Other Ethnic Groups=All other ethnic groups	2, Chinese	5
* missing=Missing	-1

gen ethnicity2 = ""

replace ethnicity2 = "white"   if inlist(ethnicity, 10, 12, 13)
replace ethnicity2 = "mixed"   if inlist(ethnicity, 8, 14, 15, 16)
replace ethnicity2 = "asian"   if inlist(ethnicity, 3, 6, 9, 11)
replace ethnicity2 = "black"   if inlist(ethnicity, 1, 4, 7)
replace ethnicity2 = "chinese" if inlist(ethnicity, 2, 5)
replace ethnicity2 = "missing" if ethnicity == -1

set more off

*log using "output/PF_WP2_P2_obj1_totals.log", text replace

**********************************************************
***One-way comparison: total PF consultations by...
**********************************************************
*------------------------------------------------------------
* PF consultations by condition
*------------------------------------------------------------
preserve

* Exclude the overall total variable from reshape
rename pf_cons_general total_pf_cons
gen long row_id = _n

*condition (row)
* Convert condition-specific variables from wide to long
reshape long num_pf_cons_, i(row_id) j(condition) string
rename num_pf_cons_ num_pf_cons

statsby sum=r(sum), by(condition) clear: summarize num_pf_cons
*collapse (sum) sum=num_pf_cons_all, by(condition)
export delimited using "output/oneway_date_condition.csv",replace

restore


*------------------------------------------------------------
* Total PF consultations by date
*------------------------------------------------------------
preserve

*statsby sum=r(sum), by(index_date_stata) clear: summarize num_pf_cons_all
collapse (sum) sum=num_pf_cons_all, by(index_date_stata)
*format index_date_stata %tdDD/NN/CCYY
format index_date_stata %tdCCYY/NN/DD
gen date = string(index_date_stata, "%tdCCYY/NN/DD")
*gen date = string(index_date_stata, "%tdDD/NN/CCYY")
order date
export delimited using "output/oneway_date.csv", replace

restore


*------------------------------------------------------------
* Total PF consultations by region
*------------------------------------------------------------
preserve

*statsby sum=r(sum), by(region) clear: summarize num_pf_cons_all
collapse (sum) sum=num_pf_cons_all, by(region)
export delimited using "output/oneway_region.csv", replace

restore


*------------------------------------------------------------
* Total PF consultations by STP
*------------------------------------------------------------
preserve

*statsby sum=r(sum), by(stp) clear: summarize num_pf_cons_all
collapse (sum) sum=num_pf_cons_all, by(stp)
export delimited using "output/oneway_stp.csv", replace

restore


*------------------------------------------------------------
* Total PF consultations by age group
*------------------------------------------------------------
preserve

*statsby sum=r(sum), by(age_group) clear: summarize num_pf_cons_all
collapse (sum) sum=num_pf_cons_all, by(age_group)
export delimited using "output/oneway_age_group.csv", replace

restore


*------------------------------------------------------------
* Total PF consultations by sex
*------------------------------------------------------------
preserve

*statsby sum=r(sum), by(sex) clear: summarize num_pf_cons_all
collapse (sum) sum=num_pf_cons_all, by(sex)
export delimited using "output/oneway_sex.csv", replace

restore


*------------------------------------------------------------
* Total PF consultations by ethnicity
*------------------------------------------------------------
preserve

*statsby sum=r(sum), by(ethnicity) clear: summarize num_pf_cons_all
collapse (sum) sum=num_pf_cons_all, by(ethnicity)
export delimited using "output/oneway_ethnicity.csv", replace

restore

preserve

*statsby sum=r(sum), by(ethnicity2) clear: summarize num_pf_cons_all
collapse (sum) sum=num_pf_cons_all, by(ethnicity2)
export delimited using "output/oneway_ethnicity2.csv", replace

restore
*------------------------------------------------------------
* Total PF consultations by IMD
*------------------------------------------------------------
preserve

*statsby sum=r(sum), by(imd) clear: summarize num_pf_cons_all
collapse (sum) sum=num_pf_cons_all, by(imd)
export delimited using "output/oneway_imd.csv", replace

restore



**********************************************************
***Two way comparisons : number of PF consultations by condition and by...
**********************************************************
preserve

gen long row_id = _n

* Includes num_pf_cons_all as condition = "all"
reshape long num_pf_cons_, i(row_id) j(condition) string
rename num_pf_cons_ num_pf_cons

* Save reshaped data temporarily
tempfile reshaped
save `reshaped'

restore


*------------------------------------------------------------
* Date × condition
*------------------------------------------------------------
use `reshaped', clear
collapse (sum) sum=num_pf_cons, by(index_date_stata condition)
*statsby sum=r(sum), by(index_date_stata condition) clear: summarize num_pf_cons
reshape wide sum, i(index_date_stata) j(condition) string
*format index_date_stata %tdDD/NN/CCYY
format index_date_stata %tdCCYY-NN-DD
gen date = string(index_date_stata, "%tdCCYY/NN/DD")
*gen date = string(index_date_stata, "%tdDD/NN/CCYY")
order date
export delimited using "output/twoway_date_condition.csv", replace


*------------------------------------------------------------
* Region × condition
*------------------------------------------------------------
use `reshaped', clear
collapse (sum) sum=num_pf_cons, by(region condition)
*statsby sum=r(sum), by(region condition) clear: summarize num_pf_cons
reshape wide sum, i(region) j(condition) string
export delimited using "output/twoway_region_condition.csv", replace


*------------------------------------------------------------
* STP × condition
*------------------------------------------------------------
use `reshaped', clear
collapse (sum) sum=num_pf_cons, by(stp condition)
*statsby sum=r(sum), by(stp condition) clear: summarize num_pf_cons
reshape wide sum, i(stp) j(condition) string
export delimited using "output/twoway_stp_condition.csv", replace


*------------------------------------------------------------
* Age group × condition
*------------------------------------------------------------
use `reshaped', clear
collapse (sum) sum=num_pf_cons, by(age_group condition)
*statsby sum=r(sum), by(age_group condition) clear: summarize num_pf_cons
reshape wide sum, i(age_group) j(condition) string
export delimited using "output/twoway_age_group_condition.csv", replace


*------------------------------------------------------------
* Sex × condition
*------------------------------------------------------------
use `reshaped', clear
collapse (sum) sum=num_pf_cons, by(sex condition)
*statsby sum=r(sum), by(sex condition) clear: summarize num_pf_cons
reshape wide sum, i(sex) j(condition) string

export delimited using "output/twoway_sex_condition.csv", replace


*------------------------------------------------------------
* Ethnicity × condition
*------------------------------------------------------------
use `reshaped', clear
collapse (sum) sum=num_pf_cons, by(ethnicity condition)
*statsby sum=r(sum), by(ethnicity condition) clear: summarize num_pf_cons
reshape wide sum, i(ethnicity) j(condition) string

export delimited using "output/twoway_ethnicity_condition.csv", replace

use `reshaped', clear
collapse (sum) sum=num_pf_cons, by(ethnicity2 condition)
*statsby sum=r(sum), by(ethnicity2 condition) clear: summarize num_pf_cons
reshape wide sum, i(ethnicity2) j(condition) string

export delimited using "output/twoway_ethnicity2_condition.csv", replace


*------------------------------------------------------------
* IMD × condition
*------------------------------------------------------------
use `reshaped', clear
collapse (sum) sum=num_pf_cons, by(imd condition)
*statsby sum=r(sum), by(imd condition) clear: summarize num_pf_cons
reshape wide sum, i(imd) j(condition) string

export delimited using "output/twoway_imd_condition.csv", replace


**********************************************************
*** Three-way comparisons:Consultation counts by condition, date and subgroup
**********************************************************

*------------------------------------------------------------
* Condition × date × region
*------------------------------------------------------------
use `reshaped', clear

*statsby sum=r(sum), by(condition index_date_stata region) clear: summarize num_pf_cons
collapse (sum) sum=num_pf_cons, by(condition index_date_stata region)
format index_date_stata %tdCCYY-NN-DD

*replace region="North_East" if region=="North East"
*replace region="North_West" if region=="North West"
*replace region="South _East" if region=="South East"
*replace region="South _West" if region=="South West"
*replace region="West_Midlands" if region=="West Midlands"
*replace region="Yorkshire_and_The_Humber" if region=="Yorkshire and The Humber"
*encode region, generate(region_num)
*drop region
reshape wide sum, i(index_date_stata region) j(condition) string
gen date = string(index_date_stata, "%tdCCYY/NN/DD")
*gen date = string(index_date_stata, "%tdDD/NN/CCYY")
order date
export delimited using "output/threeway_condition_date_region.csv", replace


*------------------------------------------------------------
* Condition × date × STP
*------------------------------------------------------------
use `reshaped', clear

*statsby sum=r(sum), by(condition index_date_stata stp) clear: summarize num_pf_cons
collapse (sum) sum=num_pf_cons, by(condition index_date_stata stp)
format index_date_stata %tdCCYY-NN-DD
reshape wide sum, i(stp index_date_stata) j(condition) string
gen date = string(index_date_stata, "%tdCCYY/NN/DD")
*gen date = string(index_date_stata, "%tdDD/NN/CCYY")
order date
export delimited using "output/threeway_condition_date_stp.csv", replace


*------------------------------------------------------------
* Condition × date × age group
*------------------------------------------------------------
use `reshaped', clear

*statsby sum=r(sum), by(condition index_date_stata age_group) clear: summarize num_pf_cons
collapse (sum) sum=num_pf_cons, by(condition index_date_stata age_group)
format index_date_stata %tdCCYY-NN-DD
*encode age_group, generate(age_group_num)
*drop age_group
reshape wide sum, i(age_group index_date_stata) j(condition) string
gen date = string(index_date_stata, "%tdCCYY/NN/DD")
*gen date = string(index_date_stata, "%tdDD/NN/CCYY")
order date
export delimited using "output/threeway_condition_date_age_group.csv", replace

*------------------------------------------------------------
* Condition × date × sex
*------------------------------------------------------------
use `reshaped', clear

*statsby sum=r(sum), by(condition index_date_stata sex) clear: summarize num_pf_cons
collapse (sum) sum=num_pf_cons, by(condition index_date_stata sex)
format index_date_stata %tdCCYY-NN-DD
reshape wide sum, i(sex index_date_stata) j(condition) string
gen date = string(index_date_stata, "%tdCCYY/NN/DD")
*gen date = string(index_date_stata, "%tdDD/NN/CCYY")
order date
export delimited using "output/threeway_condition_date_sex.csv", replace


*------------------------------------------------------------
* Condition × date × ethnicity
*------------------------------------------------------------
use `reshaped', clear

*statsby sum=r(sum), by(condition index_date_stata ethnicity) clear: summarize num_pf_cons
collapse (sum) sum=num_pf_cons, by(condition index_date_stata ethnicity)
format index_date_stata %tdCCYY-NN-DD
*replace ethnicity = subinstr(ethnicity, " ", "_", .)
reshape wide sum, i(ethnicity index_date_stata) j(condition) string
gen date = string(index_date_stata, "%tdCCYY/NN/DD")
*gen date = string(index_date_stata, "%tdDD/NN/CCYY")
order date
export delimited using "output/threeway_condition_date_ethnicity.csv", replace

use `reshaped', clear

*statsby sum=r(sum), by(condition index_date_stata ethnicity2) clear: summarize num_pf_cons
collapse (sum) sum=num_pf_cons, by(condition index_date_stata ethnicity2)
format index_date_stata %tdCCYY-NN-DD
*replace ethnicity2 = subinstr(ethnicity2, " ", "_", .)
reshape wide sum, i(ethnicity2 index_date_stata) j(condition) string
gen date = string(index_date_stata, "%tdCCYY/NN/DD")
*gen date = string(index_date_stata, "%tdDD/NN/CCYY")
order date
export delimited using "output/threeway_condition_date_ethnicity2.csv", replace


*------------------------------------------------------------
* Condition × date × IMD
*------------------------------------------------------------
use `reshaped', clear

*statsby sum=r(sum), by(condition index_date_stata imd) clear: summarize num_pf_cons
collapse (sum) sum=num_pf_cons, by(condition index_date_stata imd)
format index_date_stata %tdCCYY-NN-DD
*replace imd="5" if imd== "5 (Least Deprived)"
reshape wide sum, i(imd index_date_stata) j(condition) string
gen date = string(index_date_stata, "%tdCCYY/NN/DD")
*gen date = string(index_date_stata, "%tdDD/NN/CCYY")
order date
export delimited using "output/threeway_condition_date_imd.csv", replace


log close



/*
**************************************************
* Close totals log and open rates log
**************************************************
capture log close


log using "output/PF_WP2_P2_obj1_rates.log", replace


****************************************
****************************************
****************************************
*Calculating rates by practice and patient characteristics

* Variables that need to be summed before calculating rates
local collapse_vars ///
    num_pf_cons_uti ///
    num_pf_cons_sinusitis ///
    num_pf_cons_ibite ///
    num_pf_cons_otitismedia ///
    num_pf_cons_sorethroat ///
    num_pf_cons_shingles ///
    num_pf_cons_impetigo ///
    inc_pt_otitis_media ///
    inc_pt_sinusitis ///
    inc_pt_sore_throat ///
    inc_pt_insect_bites ///
    inc_pt_shingles ///
    inc_pt_impetigo ///
    inc_pt_uuti


* Run the same analysis for each subgroup
foreach subgroup in region stp age_group sex ethnicity imd {

    preserve

    * Obtain totals for each practice, month and subgroup
    collapse (sum) `collapse_vars', ///
        by(index_date_stata practice `subgroup')

    * Rates per 100 eligible patients
    gen rate_pf_cons_uti = ///
        100 * num_pf_cons_uti / inc_pt_uuti ///
        if inc_pt_uuti > 0

    gen rate_pf_cons_sinusitis = ///
        100 * num_pf_cons_sinusitis / inc_pt_sinusitis ///
        if inc_pt_sinusitis > 0

    gen rate_pf_cons_ibite = ///
        100 * num_pf_cons_ibite / inc_pt_insect_bites ///
        if inc_pt_insect_bites > 0

    gen rate_pf_cons_otitismedia = ///
        100 * num_pf_cons_otitismedia / inc_pt_otitis_media ///
        if inc_pt_otitis_media > 0

    gen rate_pf_cons_sorethroat = ///
        100 * num_pf_cons_sorethroat / inc_pt_sore_throat ///
        if inc_pt_sore_throat > 0

    gen rate_pf_cons_shingles = ///
        100 * num_pf_cons_shingles / inc_pt_shingles ///
        if inc_pt_shingles > 0

    gen rate_pf_cons_impetigo = ///
        100 * num_pf_cons_impetigo / inc_pt_impetigo ///
        if inc_pt_impetigo > 0

    * Convert condition-specific rates to long format
    gen long rate_row_id = _n

    reshape long rate_pf_cons_, ///
        i(rate_row_id) j(condition) string

    rename rate_pf_cons_ rate_pf_cons

    * Mean practice-level rate by condition, date and subgroup
    table condition index_date_stata `subgroup', ///
        contents(mean rate_pf_cons)

    restore
}
