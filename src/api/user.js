import request from '@/utils/request'
// 获取用户详情
export const getUserDetail = (uid) => {
  return request.get('/user/detail', { params: { uid } })
}

// 获取用户等级信息
export const getUserLevel = () => {
  return request.get('/user/level');
};

// 获取用户账号信息
export const getUserAccount = () => {
  return request.get('/user/account')
}