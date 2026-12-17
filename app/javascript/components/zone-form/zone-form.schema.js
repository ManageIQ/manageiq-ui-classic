import { componentTypes, validatorTypes } from '@@ddf';
import debouncePromise from '../../helpers/promise-debounce';
import { API } from '../../http_api';

export const asyncValidator = (value, zoneId) => {
  if (!value) {
    return Promise.reject(__('Required'));
  }
  return API.get(`/api/zones?expand=resources&filter[]=name=='${encodeURIComponent(value)}'`)
    .then((response) => {
      if (response?.resources?.find(({ id, name }) => name === value && id !== zoneId)) {
        throw __('Name has already been taken');
      }
      return undefined;
    });
};

const asyncValidatorDebounced = debouncePromise(asyncValidator);

const createSchema = (edit, recordId) => ({
  fields: [
    {
      component: componentTypes.SUB_FORM,
      name: 'zone-information-subform',
      title: __('Zone Information'),
      fields: [
        {
          component: componentTypes.TEXT_FIELD,
          id: 'name',
          name: 'name',
          label: __('Name'),
          isDisabled: edit,
          isRequired: true,
          maxLength: 50,
          validate: [(value) => asyncValidatorDebounced(value, recordId)],
        },
        {
          component: componentTypes.TEXT_FIELD,
          id: 'description',
          name: 'description',
          label: __('Description'),
          isRequired: true,
          validate: [{ type: validatorTypes.REQUIRED }],
          maxLength: 50,
        },
        {
          component: componentTypes.TEXT_FIELD,
          id: 'settings.proxy_server_ip',
          name: 'settings.proxy_server_ip',
          label: __('SmartProxy Server IP'),
          maxLength: 50,
        },
      ],
    },
    {
      component: componentTypes.SUB_FORM,
      name: 'settings',
      title: __('Settings'),
      fields: [
        {
          component: componentTypes.SELECT,
          id: 'settings.concurrent_vm_scans',
          name: 'settings.concurrent_vm_scans',
          label: __('Max Active VM Scans'),
          options: [
            { label: __('Unlimited'), value: 0 },
            ...Array(4).fill().map((_, i) => ({ label: (i + 1).toString(), value: i + 1 })),
            ...Array(10).fill().map((_, i) => ({ label: (5 * (i + 1)).toString(), value: 5 * (i + 1) })),
          ],
        },
      ],
    },
  ],
});

export default createSchema;
