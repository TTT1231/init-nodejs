import type { Router } from 'express';
import prisma from '#base/utils/dbUtils.js';
import { email, z } from 'zod';

//默认路由
export const setupDefaultRoute = (router: Router) => {
  //根路由
  router.get('/', async (req, res) => {
    const queryUser = await prisma.users.findFirst({
      where: { id: 1 },
    });
    const users = await prisma.users.findMany({
      select: { id: true },
    });
    res.send('根路由测试' + JSON.stringify(queryUser));
  });

  router.get('/zod', async (req, res) => {
    const user: {
      name: string;
      age: number;
      email: string | undefined;
    } = {
      name: '1t',
      age: 18,
      email: '',
    };

    const userSchema = {
      name: z.string().min(2, '名字至少2个字符').max(10, '名字至多10个字符'),
      age: z.number().min(0, '年龄最小0岁').max(150, '年龄最大150岁'),
      email: z.string(),
    };
    const result = z.object(userSchema).safeParse(user);
    if (!result.success) {
      return res.status(400).send(result.error.issues);
    }

    res.send('zod根路由测试');
  });
};
