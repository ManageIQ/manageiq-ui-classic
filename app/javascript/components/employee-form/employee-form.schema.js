import { componentTypes, validatorTypes } from '@@ddf';

const createSchema = () => ({
  fields: [
    {
      component: componentTypes.TEXT_FIELD,
      id: 'employee_id',
      name: 'employee_id',
      label: __('Employee ID'),
      validate: [{ type: validatorTypes.REQUIRED }],
      isRequired: true,
      maxLength: 50,
    },
    {
      component: componentTypes.TEXT_FIELD,
      id: 'name',
      name: 'name',
      label: __('Employee Name'),
      validate: [{ type: validatorTypes.REQUIRED }],
      isRequired: true,
      maxLength: 128,
    },
    {
      component: componentTypes.TEXT_FIELD,
      id: 'role',
      name: 'role',
      label: __('Role'),
      validate: [{ type: validatorTypes.REQUIRED }],
      isRequired: true,
      maxLength: 128,
    },
    {
      component: componentTypes.TEXT_FIELD,
      id: 'email',
      name: 'email',
      label: __('Email'),
      validate: [{ type: validatorTypes.REQUIRED }],
      isRequired: true,
      maxLength: 255,
    },
  ],
});

export default createSchema;
