Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796322808;
	b=tMTswQ+OvqpAz75Q9BKVnIM03PCkJ36frHMEgwowFByYybuxCNwwQOF2PpPNQr/MgrTZ
	 BnJYBmVi5HaUHu5hipRHFaPP9sljvjf4hvPp3mZLATgv3AxEI/iWVVktbo9qO9QnhQTwB
	 +8nltgfiTJ3ai918QSCD1vAEEC1Q2nHSmVbqAFGFfOUcJYlPJKtnp5Cs28psbRm/dYG8B
	 4DlPApEpIbWX6E6eG/i84FQcgK6KIELJtpF3qcp/EmkkfqLqx0InLuZomMR1TJBohiwaN
	 s3X4lJ2/DHSXHAQCiTgKR24FWk+QNSwqgDWgoWE7SQKChPq97YsPzl9PBgc0Lmz0wnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322808;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=dqlCKlFBHvQDQxYCa/XAHpnh0BVZavN8nVnJxyfgd1o=;
	b=k67EaEcTfoQCKcd83Ajzqss1VijtOBaOiJFQPoVvWNs0xD3Vr8+u/Bhz3rPp15b5/zq4
	 dEFhIceh6k6jR7hI+IqpBDdG9IQzjxHM5EUdq/t+pSAsSDl51YzeeEMrFl53ADQDAZdKy
	 hqLT74iat3j3CPF9gQcyaojgue5n6WYeWhrATGMMTomsc4V+xdYK852YqX6dKYdPI4M9O
	 QEnSJdNhbbaiL4j5Qk/h7+6Y/gnIJsponLOLYViFQW6RdGrugbPN7czn+jeSEx3knYCRZ
	 bpRvBE1YTpyDS2+PsrUpkaYVBlRJBiYv1M5Ojt0Lxez7QImkJaL4XGYD8QVf1mGGz3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MSY8OEP2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id ADA09606A322
	for <syzbot@lists.linux.dev>; Thu,  3 Dec 2026 18:33:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MSY8OEP2
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 375831F00898;
	Thu,  3 Dec 2026 18:33:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796322808;
	bh=dqlCKlFBHvQDQxYCa/XAHpnh0BVZavN8nVnJxyfgd1o=;
	h=From:To:Cc:Subject:Date;
	b=MSY8OEP2ak7hfeFV3ootC8FK5ykUvIdqwdJAVeOY4Z4BEyPzVKfOml7aXQlTtPhJv
	 VokCYicSGgBkKY8W3RsdufWgZFXwajVFvZyhuKTON7O+Ww9xxO3SrRmk0WMSNRKUtP
	 RXgRu2NngGAQm88J1IAUx2nox5vBZwjrFaVCSiMLOXMgkFQ5+fSweCW1iCF+yYZslG
	 kPb6CQc380N7aTH3gj/8bz57xjwaGjB0dr+Tj0kHq7xj6Apu9MRNb3Oe1aKfv1cV6H
	 GgZyUrs+inS/IisJNo+mO61lkmpCK77CdNjudmsWqmEvw+aip8Qo/J/qjqPv6LePUJ
	 4gadj61xxSFWg==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] drm/atomic: Fix use-after-free in drm_atomic_helper_wait_for_vblanks()
Message-ID: <6bf3549e-f500-4bc6-ada0-656182b4ca47@mail.kernel.org>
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
Date: Thu,  3 Dec 2026 18:33:28 +0000 (UTC)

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
To: "David Airlie" <airlied@gmail.com>
To: <dri-devel@lists.freedesktop.org>
To: "Maarten Lankhorst" <maarten.lankhorst@linux.intel.com>
To: "Maxime Ripard" <mripard@kernel.org>
To: "Simona Vetter" <simona@ffwll.ch>
To: "Thomas Zimmermann" <tzimmermann@suse.de>
To: "Daniel Vetter" <daniel.vetter@ffwll.ch>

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
This is an AI-generated patch subject to moderation.
Reply with '#syz upstream' to Sign-off the patch as a human author
and send it to the upstream kernel mailing lists.
Reply with '#syz reject' to reject it ('#syz unreject' to undo).

See https://goo.gle/syzbot-ai-patches for information about AI-generated patches.
You can comment on the patch as usual, syzbot will try to address
the comments and send a new version of the patch if necessary.
syzbot engineers can be reached at syzkaller@googlegroups.com.
