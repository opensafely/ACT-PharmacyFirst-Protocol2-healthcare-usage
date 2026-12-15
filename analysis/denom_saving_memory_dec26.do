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


capture mkdir "output"
capture mkdir "output/denom"

*Set and display log filepaths - logdir is set but not used
global logdir "$projectdir/logs"
di "$logdir"

*Close any log file
cap log close
*Open a log file
log using "output/denom/PF_WP2_P2_objective_1_denom_Dec26.log", replace
*log using "output/denom/run_objective_1_analysis_denom.log", replace

*Load data for obj1 analysis, and save a copy dta
cd "$projectdir"
import delimited "output/dataset_patients_obj1_denominator.csv", clear

save "output/PF WP2 P2 obj1 dummy patient raw data updates denom_Nov26.dta", replace



preserve

contract inc_pt_all_eligible, freq(count) percent(percentage) nomiss
export delimited using "output/denom/pf_cons_general_denom.csv", replace

restore

*Consultations are counted by identifying events with these codes and calculating the number of distinct consultation IDs. Multiple condition-specific PF codes recorded within the same consultation are counted as a single consultation.

tostring index_date, replace
generate index_date_stata = date(index_date, "YMD")
**generate index_date_stata = daily(index_date, "DMY")

*generate index_date_stata = date(index_date, "YMD")
format index_date_stata %td

*keep only post PF
keep if index_date_stata >= td(29feb2024)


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

**********************************************************
***One-way comparison: total PF consultations by...
**********************************************************
*------------------------------------------------------------
* PF consultations by condition denominator
*------------------------------------------------------------
rename inc_pt_all_eligible total_pf_pts

frame create out str100 condition double sum

foreach var of varlist inc_pt_* {
    local cond = subinstr("`var'", "inc_pt_", "", 1)
    quietly summarize `var', meanonly
    frame post out ("`cond'") (r(sum))
}

frame out: export delimited using "output/denom/oneway_date_condition_denom.csv", replace
frame drop out

rename total_pf_pts inc_pt_all_eligible


*------------------------------------------------------------
* Total PF consultations by date
*------------------------------------------------------------
frame put index_date_stata inc_pt_all_eligible, into(temp_date)

frame temp_date {
    collapse (sum) sum=inc_pt_all_eligible, by(index_date_stata)
    format index_date_stata %tdCCYY/NN/DD
    gen date = string(index_date_stata, "%tdCCYY/NN/DD")
    order date
    export delimited using "output/denom/oneway_date_denom.csv", replace
}

frame drop temp_date

*------------------------------------------------------------
* Total PF consultations by region
*------------------------------------------------------------
frame put region inc_pt_all_eligible, into(temp_region)

frame temp_region {
    collapse (sum) sum=inc_pt_all_eligible, by(region)
    export delimited using "output/denom/oneway_region_denom.csv", replace
}

frame drop temp_region


*------------------------------------------------------------
* Total PF consultations by STP
*------------------------------------------------------------
frame put stp inc_pt_all_eligible, into(temp_stp)

frame temp_stp {
    collapse (sum) sum=inc_pt_all_eligible, by(stp)
    export delimited using "output/denom/oneway_stp_denom.csv", replace
}

frame drop temp_stp


*------------------------------------------------------------
* Total PF consultations by age group
*------------------------------------------------------------
frame put age_group inc_pt_all_eligible, into(temp_age)

frame temp_age {
    collapse (sum) sum=inc_pt_all_eligible, by(age_group)
    export delimited using "output/denom/oneway_age_group_denom.csv", replace
}

frame drop temp_age


*------------------------------------------------------------
* Total PF consultations by sex
*------------------------------------------------------------
frame put sex inc_pt_all_eligible, into(temp_sex)

frame temp_sex {
    collapse (sum) sum=inc_pt_all_eligible, by(sex)
    export delimited using "output/denom/oneway_sex_denom.csv", replace
}

frame drop temp_sex


*------------------------------------------------------------
* Total PF consultations by ethnicity
*------------------------------------------------------------
foreach byvar in ethnicity ethnicity2 {
    frame put `byvar' inc_pt_all_eligible, into(temp_out)
    frame temp_out {
        collapse (sum) sum=inc_pt_all_eligible, by(`byvar')
        export delimited using "output/denom/oneway_`byvar'_denom.csv", replace
    }
    frame drop temp_out
}


*------------------------------------------------------------
* Total PF consultations by IMD
*------------------------------------------------------------
frame put imd inc_pt_all_eligible, into(temp_imd)

frame temp_imd {
    collapse (sum) sum=inc_pt_all_eligible, by(imd)
    export delimited using "output/denom/oneway_imd_denom.csv", replace
}

frame drop temp_imd

*/


**********************************************************
***Two way comparisons : number of PF consultations by condition and by...
**********************************************************

* Keep required variables
keep index_date_stata region stp age_group sex ethnicity ethnicity2 imd inc_pt_*

* Reduce storage requirements
compress

* Rename all condition
rename inc_pt_all_eligible inc_pt_all

local keepvars index_date_stata region stp age_group sex ethnicity ethnicity2 imd


* Reshape data
local first = 1

foreach var of varlist inc_pt_* {

    preserve

        keep `keepvars' `var'

        local cond = subinstr("`var'", "inc_pt_", "", 1)

        rename `var' num_pf_pts
        gen str50 condition = "`cond'"

        if `first' == 1 {
            save "output/denom/reshaped_denom.dta", replace
            local first = 0
        }
        else {
            tempfile current
            save `current'

            use "output/denom/reshaped_denom.dta", clear
            append using `current'
            save "output/denom/reshaped_denom.dta", replace
        }

    restore
}

* Restore original variable name
rename inc_pt_all inc_pt_all_eligible
*------------------------------------------------------------
* Date × condition
*------------------------------------------------------------
use "output/denom/reshaped_denom.dta", clear
collapse (sum) sum=num_pf_pts, by(index_date_stata condition)
*statsby sum=r(sum), by(index_date_stata condition) clear: summarize num_pf_cons
reshape wide sum, i(index_date_stata) j(condition) string
*format index_date_stata %tdDD/NN/CCYY
format index_date_stata %tdCCYY-NN-DD
gen date = string(index_date_stata, "%tdCCYY/NN/DD")
*gen date = string(index_date_stata, "%tdDD/NN/CCYY")
order date
export delimited using "output/denom/twoway_date_condition_denom.csv", replace


*------------------------------------------------------------
* Region × condition
*------------------------------------------------------------
use "output/denom/reshaped_denom.dta", clear
collapse (sum) sum=num_pf_pts, by(region condition)
*statsby sum=r(sum), by(region condition) clear: summarize num_pf_cons
reshape wide sum, i(region) j(condition) string
export delimited using "output/denom/twoway_region_condition_denom.csv", replace


*------------------------------------------------------------
* STP × condition
*------------------------------------------------------------
use "output/denom/reshaped_denom.dta", clear
collapse (sum) sum=num_pf_pts, by(stp condition)
*statsby sum=r(sum), by(stp condition) clear: summarize num_pf_cons
reshape wide sum, i(stp) j(condition) string
export delimited using "output/denom/twoway_stp_condition_denom.csv", replace


*------------------------------------------------------------
* Age group × condition
*------------------------------------------------------------
use "output/denom/reshaped_denom.dta", clear
collapse (sum) sum=num_pf_pts, by(age_group condition)
*statsby sum=r(sum), by(age_group condition) clear: summarize num_pf_cons
reshape wide sum, i(age_group) j(condition) string
export delimited using "output/denom/twoway_age_group_condition_denom.csv", replace


*------------------------------------------------------------
* Sex × condition
*------------------------------------------------------------
use "output/denom/reshaped_denom.dta", clear
collapse (sum) sum=num_pf_pts, by(sex condition)
*statsby sum=r(sum), by(sex condition) clear: summarize num_pf_cons
reshape wide sum, i(sex) j(condition) string

export delimited using "output/denom/twoway_sex_condition_denom.csv", replace


*------------------------------------------------------------
* Ethnicity × condition
*------------------------------------------------------------
use "output/denom/reshaped_denom.dta", clear
collapse (sum) sum=num_pf_pts, by(ethnicity condition)
*statsby sum=r(sum), by(ethnicity condition) clear: summarize num_pf_cons
reshape wide sum, i(ethnicity) j(condition) string

export delimited using "output/denom/twoway_ethnicity_condition_denom.csv", replace

use "output/denom/reshaped_denom.dta", clear
collapse (sum) sum=num_pf_pts, by(ethnicity2 condition)
*statsby sum=r(sum), by(ethnicity2 condition) clear: summarize num_pf_cons
reshape wide sum, i(ethnicity2) j(condition) string

export delimited using "output/denom/twoway_ethnicity2_condition_denom.csv", replace

*------------------------------------------------------------
* IMD × condition
*------------------------------------------------------------
use "output/denom/reshaped_denom.dta", clear
collapse (sum) sum=num_pf_pts, by(imd condition)
*statsby sum=r(sum), by(imd condition) clear: summarize num_pf_cons
reshape wide sum, i(imd) j(condition) string

export delimited using "output/denom/twoway_imd_condition_denom.csv", replace


**********************************************************
*** Three-way comparisons:Consultation counts by condition, date and subgroup
**********************************************************

*------------------------------------------------------------
* Condition × date × region
*------------------------------------------------------------
use "output/denom/reshaped_denom.dta", clear

*statsby sum=r(sum), by(condition index_date_stata region) clear: summarize num_pf_cons
collapse (sum) sum=num_pf_pts, by(condition index_date_stata region)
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
export delimited using "output/denom/threeway_condition_date_region_denom.csv", replace


*------------------------------------------------------------
* Condition × date × STP
*------------------------------------------------------------
use "output/denom/reshaped_denom.dta", clear

*statsby sum=r(sum), by(condition index_date_stata stp) clear: summarize num_pf_cons
collapse (sum) sum=num_pf_pts, by(condition index_date_stata stp)
format index_date_stata %tdCCYY-NN-DD
reshape wide sum, i(stp index_date_stata) j(condition) string
gen date = string(index_date_stata, "%tdCCYY/NN/DD")
*gen date = string(index_date_stata, "%tdDD/NN/CCYY")
order date
export delimited using "output/denom/threeway_condition_date_stp_denom.csv", replace


*------------------------------------------------------------
* Condition × date × age group
*------------------------------------------------------------
use "output/denom/reshaped_denom.dta", clear

*statsby sum=r(sum), by(condition index_date_stata age_group) clear: summarize num_pf_cons
collapse (sum) sum=num_pf_pts, by(condition index_date_stata age_group)
format index_date_stata %tdCCYY-NN-DD
*encode age_group, generate(age_group_num)
*drop age_group
reshape wide sum, i(age_group index_date_stata) j(condition) string
gen date = string(index_date_stata, "%tdCCYY/NN/DD")
*gen date = string(index_date_stata, "%tdDD/NN/CCYY")
order date
export delimited using "output/denom/threeway_condition_date_age_group_denom.csv", replace

*------------------------------------------------------------
* Condition × date × sex
*------------------------------------------------------------
use "output/denom/reshaped_denom.dta", clear

*statsby sum=r(sum), by(condition index_date_stata sex) clear: summarize num_pf_cons
collapse (sum) sum=num_pf_pts, by(condition index_date_stata sex)
format index_date_stata %tdCCYY-NN-DD
reshape wide sum, i(sex index_date_stata) j(condition) string
gen date = string(index_date_stata, "%tdCCYY/NN/DD")
*gen date = string(index_date_stata, "%tdDD/NN/CCYY")
order date
export delimited using "output/denom/threeway_condition_date_sex_denom.csv", replace


*------------------------------------------------------------
* Condition × date × ethnicity
*------------------------------------------------------------
use "output/denom/reshaped_denom.dta", clear

*statsby sum=r(sum), by(condition index_date_stata ethnicity) clear: summarize num_pf_cons
collapse (sum) sum=num_pf_pts, by(condition index_date_stata ethnicity)
format index_date_stata %tdCCYY-NN-DD
*replace ethnicity = subinstr(ethnicity, " ", "_", .)
reshape wide sum, i(ethnicity index_date_stata) j(condition) string
gen date = string(index_date_stata, "%tdCCYY/NN/DD")
*gen date = string(index_date_stata, "%tdDD/NN/CCYY")
order date
export delimited using "output/denom/threeway_condition_date_ethnicity_denom.csv", replace

use "output/denom/reshaped_denom.dta", clear

*statsby sum=r(sum), by(condition index_date_stata ethnicity2) clear: summarize num_pf_cons
collapse (sum) sum=num_pf_pts, by(condition index_date_stata ethnicity2)
format index_date_stata %tdCCYY-NN-DD
*replace ethnicity2 = subinstr(ethnicity, " ", "_", .)
reshape wide sum, i(ethnicity2 index_date_stata) j(condition) string
gen date = string(index_date_stata, "%tdCCYY/NN/DD")
*gen date = string(index_date_stata, "%tdDD/NN/CCYY")
order date
export delimited using "output/denom/threeway_condition_date_ethnicity2_denom.csv", replace
*------------------------------------------------------------
* Condition × date × IMD
*------------------------------------------------------------
use "output/denom/reshaped_denom.dta", clear

*statsby sum=r(sum), by(condition index_date_stata imd) clear: summarize num_pf_cons
collapse (sum) sum=num_pf_pts, by(condition index_date_stata imd)
format index_date_stata %tdCCYY-NN-DD
*replace imd="5" if imd== "5 (Least Deprived)"
reshape wide sum, i(imd index_date_stata) j(condition) string
gen date = string(index_date_stata, "%tdCCYY/NN/DD")
*gen date = string(index_date_stata, "%tdDD/NN/CCYY")
order date
export delimited using "output/denom/threeway_condition_date_imd_denom.csv", replace


*log close

