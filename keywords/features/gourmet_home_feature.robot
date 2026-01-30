*** Keywords ***
Change from default language to expected language
    [Arguments]    ${lang}
    common.Click element when ready    ${gourmet_home_locator.btn_change_language}
    ${new_locator}    String.Replace string    ${gourmet_home_locator.opt_selected_language}
    ...    ***language***    ${language['${lang}']}
    common.Click element when ready    ${new_locator}
    gourmet_home_page.Verify language is changed    ${lang}