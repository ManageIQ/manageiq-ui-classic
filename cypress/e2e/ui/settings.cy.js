describe('Settings > My Settings', () => {
  const interceptUserSettingsLoad = (alias = 'userSettingsLoad') => {
    cy.interceptApi({
      method: 'GET',
      alias,
      urlPattern: '/api/users/*',
      triggerFn: () => cy.menu('Settings', 'My Settings'),
    });
  };

  // Saving reloads the page. Until the reload finishes the old form is still dirty, so logging out
  // opens a native "Abandon changes?" confirm that hangs headless Chrome. Wait for the reload and
  // for the fresh form to render before continuing.
  const saveAndWaitForReload = () => {
    cy.window().then((win) => {
      win.beforeSaveReloadMarker = true;
    });
    cy.intercept('PATCH', '/api/users/*').as('settingsUpdate');
    cy.getFormButtonByTypeWithText({
      buttonText: 'Save',
      buttonType: 'submit',
    }).click();
    cy.wait('@settingsUpdate').its('response.statusCode').should('eq', 200);
    cy.window().should((win) => {
      expect(win.beforeSaveReloadMarker).to.be.undefined;
    });
    cy.get('[name="general-subform"] > :nth-child(2) > .cds--select');
  };

  beforeEach(() => {
    cy.login();
    interceptUserSettingsLoad();
  });

  afterEach(() => {
    cy.appDbState('restore');
  });

  it('Saves the start page setting', () => {
    cy.getFormInputFieldByIdAndType({ inputId: 'display.startpage' }).then(
      (value) => {
        expect(value[0].value).to.be.oneOf(['', 'Overview / Dashboard', 'Overview / Utilization']);
      }
    );
    cy.changeSelect('display.startpage', 'Overview / Utilization');
    saveAndWaitForReload();

    cy.menu('Logout');
    cy.login();
    cy.url().should('include', '/utilization');

    interceptUserSettingsLoad('userSettingsReload');
    cy.getFormInputFieldByIdAndType({ inputId: 'display.startpage' }).should(
      'have.value',
      'Overview / Utilization'
    );
    cy.changeSelect('display.startpage', 'Overview / Dashboard');
    saveAndWaitForReload();

    cy.menu('Logout');
    cy.login();
    cy.url().should('include', '/dashboard');
  });
});
