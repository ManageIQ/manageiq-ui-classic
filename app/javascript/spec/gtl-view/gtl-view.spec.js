import fetchMock from 'fetch-mock';
import { render, waitFor } from '@testing-library/react';
import GtlView from '../../components/gtl-view';

describe('GtlView component', () => {
  beforeAll(() => {
    fetchMock.mockGlobal();
  });

  beforeEach(() => {
    fetchMock.removeRoutes();
    fetchMock.callHistory.clear();
    window.ManageIQ = window.ManageIQ || {};
    window.ManageIQ.controller = 'ems_cloud';
    window.ManageIQ.gridChecks = ['stale-record-id'];
    fetchMock.post('/ems_cloud/report_data', {
      data: { head: [], rows: [] },
      settings: {},
      messages: [],
    });
  });

  afterEach(() => {
    window.ManageIQ.gridChecks = [];
  });

  it('sets ManageIQ.gridChecks on mount when records prop is provided', async() => {
    render(<GtlView records={['1', '2']} />);
    await waitFor(() => {
      expect(window.ManageIQ.gridChecks).toEqual(['1', '2']);
    });
  });

  it('clears stale ManageIQ.gridChecks on mount when records prop is empty', async() => {
    window.ManageIQ.gridChecks = ['stale-id-1', 'stale-id-2'];
    render(<GtlView records={[]} />);
    await waitFor(() => {
      expect(window.ManageIQ.gridChecks).toEqual([]);
    });
  });

  it('clears stale ManageIQ.gridChecks on mount when records prop is null or undefined', async() => {
    window.ManageIQ.gridChecks = ['stale-id-1', 'stale-id-2'];
    render(<GtlView />);
    await waitFor(() => {
      expect(window.ManageIQ.gridChecks).toEqual([]);
    });
  });

  it('updates ManageIQ.gridChecks when records prop changes', async() => {
    const { rerender } = render(<GtlView records={['1']} />);
    await waitFor(() => {
      expect(window.ManageIQ.gridChecks).toEqual(['1']);
    });

    rerender(<GtlView records={[]} />);
    await waitFor(() => {
      expect(window.ManageIQ.gridChecks).toEqual([]);
    });
  });

  it('cleans up ManageIQ.gridChecks on component unmount', async() => {
    const { unmount } = render(<GtlView records={['1', '2']} />);
    await waitFor(() => {
      expect(window.ManageIQ.gridChecks).toEqual(['1', '2']);
    });

    unmount();
    await waitFor(() => {
      expect(window.ManageIQ.gridChecks).toEqual([]);
    });
  });
});
