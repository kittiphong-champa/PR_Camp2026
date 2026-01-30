*** Keywords ***
Get current language from homepage
    SeleniumLibrary.Wait until element is visible    ${gourmet_home_locator.btn_change_language}    ${timeout_10s}
    ${current_language}    SeleniumLibrary.Get text    ${gourmet_home_locator.btn_change_language}
    RETURN    ${current_language}

Verify default language is match with expected
    [Arguments]    ${actual_language}    ${expected_language}
    BuiltIn.Should be equal as strings    ${actual_language}    ${expected_language}

Verify language is changed
    [Arguments]    ${lang}=EN
    SeleniumLibrary.Wait until element is visible    ${gourmet_home_locator.btn_change_language}    ${timeout_10s}
    SeleniumLibrary.Wait until element is visible    ${gourmet_home_locator.btn_category}    ${timeout_10s}
    ${current_language}    SeleniumLibrary.Get text    ${gourmet_home_locator.btn_change_language}
    ${current_category_language}    SeleniumLibrary.Get text    ${gourmet_home_locator.btn_category}
    ${current_url_language}    SeleniumLibrary.Get location
    IF    "${language['${lang}']}" == "${current_language}"
        BuiltIn.Should be equal    ${current_language}    ${language['${lang}']}
        BuiltIn.Should be equal    ${current_category_language}    ${category['${lang}']}
        BuiltIn.Should be equal    ${current_url_language}    ${current_url['${lang}']}
        SeleniumLibrary.Capture page screenshot    result/result.png
    ELSE
        Fail    msg= Fail เนื่องจาก Defect ภาษาไม่เปลี่ยน
    END