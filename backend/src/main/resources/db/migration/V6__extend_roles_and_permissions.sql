INSERT INTO roles (id, code, name, description)
VALUES (gen_random_uuid(),
        'OPERATIONS_MANAGER',
        'Operations Manager',
        'Manages locations, the product catalog, inventory, transfer orders, and picking operations across all locations.');

INSERT INTO permissions (id, code, description)
VALUES (gen_random_uuid(),
        'LOCATION_ACCESS_GLOBAL',
        'Access all locations without explicit location assignments.'),
        (gen_random_uuid(), 'INVENTORY_READ_GLOBAL',
        'View inventory levels and low-stock records across all locations.');

INSERT INTO role_permissions (role_id, permission_id)
SELECT r.id, p.id
FROM roles r
         CROSS JOIN permissions p
WHERE (r.code IN ('ADMIN', 'OPERATIONS_MANAGER')
    AND p.code = 'LOCATION_ACCESS_GLOBAL')
   OR (r.code IN ('WAREHOUSE_MANAGER', 'STORE_MANAGER')
    AND p.code = 'INVENTORY_READ_GLOBAL');

INSERT INTO role_permissions (role_id, permission_id)
SELECT r.id, p.id
FROM roles r
         CROSS JOIN permissions p
WHERE r.code = 'OPERATIONS_MANAGER'
  AND p.code IN (
    'PRODUCT_READ',
    'PRODUCT_WRITE',
    'LOCATION_READ',
    'LOCATION_MANAGE',
    'INVENTORY_READ',
    'INVENTORY_CREATE',
    'INVENTORY_CONFIGURE',
    'INVENTORY_ADJUST',
    'TRANSFER_ORDER_READ',
    'TRANSFER_ORDER_CREATE',
    'TRANSFER_ORDER_EDIT',
    'TRANSFER_ORDER_SUBMIT',
    'TRANSFER_ORDER_DISPATCH',
    'TRANSFER_ORDER_RECEIVE',
    'TRANSFER_ORDER_CANCEL',
    'PICKING_READ',
    'PICKING_ASSIGN',
    'PICKING_SHORTAGE_APPROVE'
);

DELETE FROM role_permissions
WHERE role_id = (SELECT id FROM roles WHERE code = 'ADMIN')
  AND permission_id = (SELECT id FROM permissions WHERE code = 'PRODUCT_WRITE');

UPDATE roles
SET description = 'Manages user accounts, roles, permission assignments, and locations.'
WHERE code = 'ADMIN';