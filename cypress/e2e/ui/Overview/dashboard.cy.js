// Selectors
const WIDGET_MENU_OPTION_SELECTOR = '.cds--overflow-menu-options .cds--overflow-menu-options__btn';

// The widget overflow menu closes itself whenever #main-content scrolls (see widget-wrapper/index.jsx), and Cypress
// scrolls an element into view as part of clicking it. That scroll event can land right after the menu opens and close
// it again. Scroll the menu button into view first, then click without scrolling so opening the menu cannot scroll.
function openWidgetMenu(getCard) {
  getCard().find('button.widget-overflow-menu').scrollIntoView();
  getCard().find('button.widget-overflow-menu').click({ scrollBehavior: false });
}

function clickWidgetMenuOption(optionText) {
  cy.contains(WIDGET_MENU_OPTION_SELECTOR, optionText).click({ scrollBehavior: false });
}

function assertNoSpinnersAreRendered() {
  cy.get('body').find('.loadingSpinner').should('not.exist');
  cy.get('body').find('#spinner_div').should('not.be.visible');
}

describe('Overview > Dashboard Tests', () => {
  const defaultCards = [];

  beforeEach(() => {
    cy.login();
    cy.menu('Overview', 'Dashboard');
    cy.get('.card-pf', { timeout: 10000 }).should('have.length.at.least', 1);
    assertNoSpinnersAreRendered();
    defaultCards.length = 0;
    cy.get('.card-pf').then((cards) => {
      const nums = [...Array(cards.length).keys()];
      nums.forEach((index) => {
        defaultCards[index] = cards[index].firstChild.innerText;
      });
    });
  });

  it('Default dashboard widgets loaded', () => {
    cy.get('.card-pf')
      .should('have.length', defaultCards.length)
      .then((cards) => {
        const nums = [...Array(cards.length).keys()];
        nums.forEach((index) => {
          cy.get(cards[index]).contains(defaultCards[index]);
        });
      });
  });


  it('Minimize a widget', () => {
    openWidgetMenu(() => cy.get('.card-pf').eq(0));
    clickWidgetMenuOption('Minimize');
    cy.get('.card-pf')
      .eq(0)
      .children()
      .eq(1)
      .should('have.css', 'display', 'none');

  // TODO: Fix the maximize test
  // cy.get('.card-pf').then((cards) => {
  //   cy.get(cards[0]).then((card) => {
  //     cy.get(card.children()[0].children[0].children[0]).click().then(() => {
  //       cy.get('.cds--overflow-menu-options').then((menuItems) => {
  //         cy.get(menuItems.children()[1]).click().then(() => {
  //           expect(card.children()[1].style.display).to.equal('block');
  //         });
  //       });
  //     });
  //   });
  // });
  });

  it('Zoom a widget', () => {
    openWidgetMenu(() => cy.get('.card-pf').eq(0));
    clickWidgetMenuOption('Zoom in');
    cy.get('#lightbox-panel').should('have.css', 'display', 'block');
    cy.get('#zoomed_chart_div .card-pf-heading .card-pf-title').should(
      'contain',
      defaultCards[0]
    );
  });

  it('Refresh a widget', () => {
    openWidgetMenu(() => cy.get('.card-pf').eq(0));
    cy.get('.card-pf')
      .eq(0)
      .within(() => {
        cy.root()
          .children()
          .eq(1)
          .invoke('attr', 'id')
          .then((id) => {
            const widgetId = id.split('_')[1].replace('w', '');
            cy.intercept('GET', `/dashboard/widget_chart_data/${widgetId}`).as(
              'refreshWidget'
            );
          });
      });
    clickWidgetMenuOption('Refresh');
    cy.wait('@refreshWidget').then((refreshWidgetResponse) => {
      expect([200, 304]).to.include(refreshWidgetResponse.response.statusCode);
    });
    // TODO: replace with expect_flash command
    cy.get('.alert-success').contains('was refreshed');
  });

  describe('Verify add, remove, and reset actions', () => {
    it('Add and remove a widget', () => {
      const newCards = [];
      let newCard = '';

      cy.intercept('POST', '/dashboard/widget_add*').as('widgetAdd');
      cy.intercept('GET', '/dashboard/show*').as('dashboardReload');
      cy.intercept('POST', '/dashboard/widget_close*').as('widgetClose');

      cy.get('#dashboard-add-widget-menu')
        .click()
        .then(() => {
          cy.get('.scrollable-options').then((list) => {
            newCard = list.children()[0].innerText;
            cy.get(list.children()[0]).click();
          });
        });

      cy.wait('@widgetAdd');
      cy.wait('@dashboardReload').then(() => {
        assertNoSpinnersAreRendered();
      });
      cy.get('.card-pf')
        .its('length')
        .should('eq', defaultCards.length + 1);
      cy.get('.card-pf').then((cards) => {
        const nums = [...Array(cards.length).keys()];
        nums.forEach((index) => {
          newCards[index] = cards[index].firstChild.innerText;
        });
        expect(newCards).to.include(newCard);

        // Find and click the widget that was just added
        openWidgetMenu(() => cy.contains('.card-pf', newCard));
        cy.contains(WIDGET_MENU_OPTION_SELECTOR, 'Remove Widget')
          .should('be.visible')
          .click({ scrollBehavior: false });
      });

      // Interact with the modal
      cy.expect_modal({
        modalContentExpectedTexts: ['want to remove'],
        targetFooterButtonText: 'OK',
      });
      // TODO: replace with expect_flash command
      cy.get('.alert-success').contains('removed');

      cy.wait('@widgetClose').then(() => {
        assertNoSpinnersAreRendered();
      });
      cy.get('.card-pf').its('length').should('eq', defaultCards.length);
      cy.get('.card-pf').then((cards) => {
        const nums = [...Array(cards.length).keys()];
        nums.forEach((index) => {
          cy.get(cards[index]).contains(defaultCards[index]);
        });
      });
    });

    it('Reset dashboard back to default widgets', () => {
      cy.intercept('POST', '/dashboard/widget_add*').as('widgetAdd');
      cy.intercept('GET', '/dashboard/show*').as('dashboardReload');
      cy.intercept('POST', '/dashboard/reset_widgets').as('resetWidgets');

      cy.get('#dashboard-add-widget-menu')
        .click()
        .then(() => {
          cy.get('.scrollable-options').then((list) => {
            cy.get(list.children()[0]).click();
          });
        });
      cy.wait('@widgetAdd');
      cy.wait('@dashboardReload').then(() => {
        assertNoSpinnersAreRendered();
      });

      cy.get('.card-pf')
        .its('length')
        .should('eq', defaultCards.length + 1);

      cy.expect_browser_confirm_with_text({
        containsText: "reset this Dashboard's Widgets to the defaults",
        confirmTriggerFn: () => cy.get('#reset-dashboard-button').should('be.visible').click(),
      });

      cy.wait('@resetWidgets');
      cy.wait('@dashboardReload').then(() => {
        assertNoSpinnersAreRendered();
      });

      cy.get('.card-pf').should('have.length', defaultCards.length);
      cy.get('.card-pf').then((cards) => {
        const nums = [...Array(cards.length).keys()];
        nums.forEach((index) => {
          cy.get(cards[index]).contains(defaultCards[index]);
        });
      });
    });
  });
});
