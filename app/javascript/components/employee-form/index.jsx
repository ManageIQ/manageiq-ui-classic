import React, { useState, useEffect } from 'react';
import { Grid } from 'carbon-components-react';
import PropTypes from 'prop-types';
import MiqFormRenderer from '@@ddf';
import createSchema from './employee-form.schema';
import miqRedirectBack from '../../helpers/miq-redirect-back';

const EmployeeForm = ({ recordId }) => {
  const [{ isLoading, initialValues }, setState] = useState({
    isLoading: !!recordId,
    initialValues: {},
  });

  useEffect(() => {
    if (recordId) {
      API.get(`/api/employees/${recordId}`)
        .then((initialValues) => {
          setState({ initialValues, isLoading: false });
        })
        .catch(() => {
          miqRedirectBack(
            __('Unable to load Employee details.'),
            'error',
            '/employee/show_list'
          );
        });
    }
  }, [recordId]);

  const onSubmit = (values) => {
    miqSparkleOn();

    const request = recordId
      ? API.patch(`/api/employees/${recordId}`, values)
      : API.post('/api/employees', values);

    request.then(() => {
      const message = recordId
        ? __('Employee updated successfully.')
        : __('Employee created successfully.');

      miqRedirectBack(message, 'success', '/employee/show_list');
    }).catch(miqSparkleOff);
  };

  const onCancel = () => {
    miqRedirectBack(
      __('Employee form cancelled.'),
      'warning',
      '/employee/show_list'
    );
  };

  return !isLoading && (
    <Grid>
      <MiqFormRenderer
        initialValues={initialValues}
        schema={createSchema()}
        onSubmit={onSubmit}
        onCancel={onCancel}
        canReset={!!recordId}
        buttonsLabels={{
          submitLabel: recordId ? __('Save') : __('Add'),
        }}
      />
    </Grid>
  );
};

EmployeeForm.propTypes = {
  recordId: PropTypes.string,
};

EmployeeForm.defaultProps = {
  recordId: undefined,
};

export default EmployeeForm;
