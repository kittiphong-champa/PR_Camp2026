*** Settings ***
Documentation    Test
Resource    ${CURDIR}/../keywords/import.robot
Variables    ${CURDIR}/../resources/testdata/data.yaml

Test Setup    Open website
Test Teardown    Close website

*** Test Cases ***
TC01
    [Documentation]    Verify that all category images are visible on the Monline home page, and that the user can select a category, 
    ...    navigate to the Gourmet home page, and change the language successfully
    [Tags]    TC01
    monline_home_page.Verify all category in website should be visible
    monline_home_page.Go to the expected page    ${category_page['Gourmet']}
    ${current_language}    gourmet_home_page.Get current language from homepage
    gourmet_home_page.Verify default language is match with expected    ${current_language}    ${language['TH']}
    gourmet_home_feature.Change from default language to expected language    ${lang['EN']}
