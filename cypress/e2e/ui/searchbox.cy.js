describe('Search box', () => {
  beforeEach(() => {
    cy.login();
  });

  it('Menu search', () => {
    cy.get('#main-menu nav.primary > ul > li').contains('a > span', 'Overview').click();
    cy.get('.menu-search input').should('be.visible').type('Catalog');
    cy.get('.menu-results').contains('Results 1');
    cy.get('.menu-results').find('#menu_item_catalogs').should('exist');
  });

  it('Is present on list view page', () => {
    cy.menu('Compute', 'Clouds', 'Providers');
    cy.expect_search_box();
  });

  it('Is present on explorer page', () => {
    cy.menu('Services', 'Workloads');
    cy.expect_search_box();
  });

  it('Is not present on non-list page', () => {
    cy.menu('Overview', 'Dashboard');
    cy.expect_no_search_box();
  });

  it('Is present on list view page', () => {
    cy.menu('Control', 'Alerts');
    cy.expect_search_box();
  });
});
