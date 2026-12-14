Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244520;
	b=2JG+w4GnHJbfryadCZCu2MzByBBNnwH/Xb0qkAu466++rkYwvuCIoeljUcbUzjtAJ/6Q
	 +vA/MZIDUfdrCPCGi7jl+2dbsVlzc9sq+rxC3BFcPMM/zOgaqf4nNPk6P51bXGttL4no7
	 +F2cImZzcJEcupMxtPG2tT6kuq3CMVQ/qgVvAjdc+qi4lWwLkaAp8auwsMWjpb05nvjbV
	 6KYvy60Nl3BubEJl5Arthx34QdA4n7H4FhyJhAImPr9tFjsUBGmzuPHC1uYQKK3QwtNZu
	 tfhs1HS4KimkQDQCawD1DVN2G5+0cqRNgExsYPhmYXunosRg16805QwHdUhn1AIa+zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244520;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=9a5uIHnfilW3ESMsRTpz65nihQmotoVRsvgfs3V/8VQ=;
	b=qI5/sR+yotFwkHW0pAcXj1NO/B3L6MSPwgK76uBnB42WCB8Dz5AO8X6G6o6taQX8Aw7s
	 dGhIUt68WYrNtxcEA4DrYDGBJLDVDlD3M/VN3iR1JctIkbdN+AJg3mRgxwI4IaTiBFplQ
	 97X+6AYALPnNEACbHSl0odRJRgd1zgyTfGEiHQU85mEDpW0bqmPw3svFNqG298zgCOLMC
	 +b/Fw4r+/2XnpjW5re96J3yQ/6TAWR6LjFBE9cRHy2xO5Q/dR9MN+g0VHankSYt2rt8sX
	 7vMzSioTm/VG1MOBIC4Daxu5O86Me59X9632pLRlQbqgi9xYkkVLpIHovyNY9dxqcSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mLUNm8RD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id A3B26606A689
	for <syzbot@lists.linux.dev>; Mon, 14 Dec 2026 10:35:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mLUNm8RD
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id D11621F01567;
	Mon, 14 Dec 2026 10:35:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797244520;
	bh=9a5uIHnfilW3ESMsRTpz65nihQmotoVRsvgfs3V/8VQ=;
	h=From:To:Cc:Subject:Date;
	b=mLUNm8RDIoMVjx5ILD4o70O/U5iynYSf5K5BawYbzBSxn+gLbA0SCIr8BFeyiZ/VO
	 g7Dti6Qr9bh+32yugdrYbiBonrk56f944LMOxcu4vf8iOHBYYAe1la9BDE7lFGMqNi
	 Fu6gqzOqfp2YGgkbwd08d0v9nNSkWY/R/LeEF6cfxzGixcHWYQfj98P95+ZR+CyWmA
	 yvKdQfxSue+ycR38WhI8q7HlPfO8c4cQjyBE/z6+Y/IUfg7X7qAARrody5d7FLm1Xv
	 67kyFsgr13aRGjojWmPUMTJsOrx5eF0SWT2xY4ZGcoXSwkxrN2EU3gYonRWoSpItIo
	 JG9ANa1zZSVyQ==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-bugs@googlegroups.com, Krystian Kaniewski <krystianmkaniewski@gmail.com>, "David Airlie" <airlied@gmail.com>, <dri-devel@lists.freedesktop.org>, "Maarten Lankhorst" <maarten.lankhorst@linux.intel.com>, "Maxime Ripard" <mripard@kernel.org>, "Simona Vetter" <simona@ffwll.ch>, "Thomas Zimmermann" <tzimmermann@suse.de>, "Daniel Vetter" <daniel.vetter@ffwll.ch>
Cc: syzbot@lists.linux.dev
Subject: [PATCH] drm/atomic: Fix use-after-free in drm_atomic_helper_wait_for_vblanks()
Message-ID: <9aa59b37-f8a7-4d75-b170-9f3ad706aa75@mail.kernel.org>
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Date: Mon, 14 Dec 2026 10:35:19 +0000 (UTC)

From: Krystian Kaniewski <krystianmkaniewski@gmail.com>

In the atomic commit pipeline, drm_atomic_helper_wait_for_vblanks() is
called after drm_atomic_helper_commit_hw_done() has signaled completion of
the hardware commit. Once drm_atomic_helper_swap_state() installs
new_crtc_state into crtc->state and hw_done is signaled, the commit no
longer owns new_crtc_state. A subsequent commit only waits on hw_done and
flip_done before swapping out and freeing the previous crtc->state via
drm_atomic_commit_default_clear(). If a nonblocking commit's commit_work
worker is preempted between drm_atomic_helper_commit_hw_done() and
drm_atomic_helper_wait_for_vblanks(), a concurrent synchronous commit can
free new_crtc_state, causing a slab-use-after-free read when
drm_atomic_helper_wait_for_vblanks() checks new_crtc_state->active.

Add a bool active field to struct __drm_crtcs_state, reset it in
drm_atomic_commit_default_clear(), and cache new_crtc_state->active into
state->crtcs[i].active during drm_atomic_helper_swap_state() before hw_done
can be signaled. Update drm_atomic_helper_wait_for_vblanks() to iterate
with for_each_old_crtc_in_state() and check state->crtcs[i].active instead
of dereferencing new_crtc_state. This keeps the flag within the lifetime of
struct drm_atomic_commit without delaying hw_done until after vblank waits.

Fixes: 9f2a7950e77a ("drm/atomic-helper: nonblocking commit support")
Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+0f999d26a4fd79c3a23b@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=0f999d26a4fd79c3a23b
Link: https://syzkaller.appspot.com/ai_job?id=a0c63f30-6a0c-4071-bd8a-8aeba5423908
Signed-off-by: Krystian Kaniewski <krystianmkaniewski@gmail.com>

---
diff --git a/drivers/gpu/drm/drm_atomic.c b/drivers/gpu/drm/drm_atomic.c
index 9bb761eda..25414f803 100644
--- a/drivers/gpu/drm/drm_atomic.c
+++ b/drivers/gpu/drm/drm_atomic.c
@@ -318,6 +318,7 @@ void drm_atomic_commit_default_clear(struct drm_atomic_commit *state)
 		state->crtcs[i].state_to_destroy = NULL;
 		state->crtcs[i].old_state = NULL;
 		state->crtcs[i].new_state = NULL;
+		state->crtcs[i].active = false;
 
 		if (state->crtcs[i].commit) {
 			drm_crtc_commit_put(state->crtcs[i].commit);
diff --git a/drivers/gpu/drm/drm_atomic_helper.c b/drivers/gpu/drm/drm_atomic_helper.c
index ccfe3840d..24c50f89b 100644
--- a/drivers/gpu/drm/drm_atomic_helper.c
+++ b/drivers/gpu/drm/drm_atomic_helper.c
@@ -1890,7 +1890,7 @@ drm_atomic_helper_wait_for_vblanks(struct drm_device *dev,
 				   struct drm_atomic_commit *state)
 {
 	struct drm_crtc *crtc;
-	struct drm_crtc_state *old_crtc_state, *new_crtc_state;
+	struct drm_crtc_state *old_crtc_state;
 	int i, ret;
 	unsigned int crtc_mask = 0;
 
@@ -1901,8 +1901,8 @@ drm_atomic_helper_wait_for_vblanks(struct drm_device *dev,
 	if (state->legacy_cursor_update)
 		return;
 
-	for_each_oldnew_crtc_in_state(state, crtc, old_crtc_state, new_crtc_state, i) {
-		if (!new_crtc_state->active)
+	for_each_old_crtc_in_state(state, crtc, old_crtc_state, i) {
+		if (!state->crtcs[i].active)
 			continue;
 
 		ret = drm_crtc_vblank_get(crtc);
@@ -3333,6 +3333,7 @@ int drm_atomic_helper_swap_state(struct drm_atomic_commit *state,
 		new_crtc_state->state = NULL;
 
 		state->crtcs[i].state_to_destroy = old_crtc_state;
+		state->crtcs[i].active = new_crtc_state->active;
 		crtc->state = new_crtc_state;
 
 		if (new_crtc_state->commit) {
diff --git a/include/drm/drm_atomic.h b/include/drm/drm_atomic.h
index 3ae35b09c..5224e1a98 100644
--- a/include/drm/drm_atomic.h
+++ b/include/drm/drm_atomic.h
@@ -231,6 +231,17 @@ struct __drm_crtcs_state {
 
 	s32 __user *out_fence_ptr;
 	u64 last_vblank_count;
+
+	/**
+	 * @active:
+	 *
+	 * Cached value of &drm_crtc_state.active from @new_state, saved in
+	 * drm_atomic_helper_swap_state() for use by
+	 * drm_atomic_helper_wait_for_vblanks() after
+	 * drm_atomic_helper_commit_hw_done() is called, when @new_state may
+	 * already have been freed by a concurrent commit.
+	 */
+	bool active;
 };
 
 struct __drm_connnectors_state {


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
See https://goo.gle/syzbot-ai-patches for information about AI-generated patches.
The person who has signed off on the patch is responsible for
addressing comments.
syzbot engineers can be reached at syzkaller@googlegroups.com.
