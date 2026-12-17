/**
 * 规范化 getInfo 返回的角色与权限（兼容 Set 序列化、admin 角色补全）
 * @param {Record<string, any>} res
 * @returns {{ roles: string[], permissions: string[] }}
 */
export function normalizeAuthPayload(res) {
  const toArray = (val) => {
    if (Array.isArray(val)) {
      return val.filter((v) => v != null && v !== '');
    }
    if (val && typeof val === 'object') {
      return Object.values(val).filter((v) => v != null && v !== '');
    }
    if (typeof val === 'string' && val) {
      return [val];
    }
    return [];
  };

  let roles = toArray(res?.roles);
  let permissions = toArray(res?.permissions);
  const user = res?.user || {};
  const userId = user.userId ?? user.user_id;
  const isSuperAdmin =
    userId === 1 ||
    userId === '1' ||
    roles.some((r) => String(r).toLowerCase() === 'admin');

  if (isSuperAdmin) {
    if (!roles.includes('admin')) {
      roles = [...roles, 'admin'];
    }
    if (!permissions.includes('*:*:*')) {
      permissions = [...permissions, '*:*:*'];
    }
  }

  return { roles, permissions };
}

export function isSuperAdminAuth(roles = [], permissions = []) {
  return (
    roles.some((r) => String(r).toLowerCase() === 'admin') ||
    permissions.includes('*:*:*')
  );
}
