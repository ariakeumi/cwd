import app from './src/index';
import type { Bindings } from './src/bindings';

type PagesBindings = Bindings & { ASSETS: Fetcher };

export default {
	fetch(request: Request, env: PagesBindings, ctx: ExecutionContext): Response | Promise<Response> {
		const { pathname } = new URL(request.url);
		if (pathname.startsWith('/admin/') && (!env.ADMIN_NAME?.trim() || !env.ADMIN_PASSWORD?.trim())) {
			return Response.json({ message: 'CWD administrator setup is pending.' }, { status: 503 });
		}
		if (pathname === '/' || pathname.startsWith('/api/') || pathname.startsWith('/admin/')) {
			if (!env.CWD_DB) return Response.json({ message: 'CWD database setup is pending.' }, { status: 503 });
			return app.fetch(request, env, ctx);
		}
		return env.ASSETS.fetch(request);
	},
};
