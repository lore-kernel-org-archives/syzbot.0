Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798353044;
	b=z0GUPEwsgNXO5lcW8Vzgxjk+fFmRoFn/Y723kCr8OWLk3z61B4/7Am4hOIlU/k1KnJ6F
	 drhulFHIrTTrOpAIe9058NIjMvkeIQaaDakDQYTo6LjL6mYLNvB7TBz8sLKcPbcrNCbB3
	 qjNSCAr/io25mYKKYJE9qCca7NjmYOC27fnx/NGffAD969wyKWpJOkpZpkOyfRfkupFNS
	 7LE4Zb1+ViQ3ZIl4P2OYBxf94thy9dLeGzRoT7WFjgk7GrjwhCOBe/jdCeyBOcNT/pCOM
	 bTnjR2CcI09JKP0UjaXQTNjX4q/aSdwSCo2zRAnOgd6adcnhPhje+dfhvTGLYb2+69g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798353044;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=yRugAGSl3W/V+bcxznr6uq1VndZvjMfwsKfjNSIM8b4=;
	b=PBGsy2OKYZPINCLcWA3tz6Dlx/rCF5HakA+MWQ1DBXd592F5dwoDR9E/9lSgn0Slb4Wc
	 wExTmWis/Hjm1ksOCqa/W65XkLbseFxF+3e4q9HQF9DM4OXexUIsRs0VfMMpanP+H/K81
	 Nf5YlGbFjBRS1xKcwZrwtIzCMzuQ58e0YmqE7GVRV2d4SXvxmeol4XmJc96PQUXtLooOt
	 jqvflLoB0xzLWl83yYbJYHsavLq9YgV8sYJLQjhauDPxhmdJH+kGXyUsB8revfJYA0y1S
	 CupEIXWOGhliYgyr0Y55TD7Z8jJa5RvDvIX3270ANCV4nhOFTN1QtHtcTPxgy8VaEIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="X6/kLju3";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id D817B606A31A
	for <syzbot@lists.linux.dev>; Sun, 27 Dec 2026 06:30:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X6/kLju3
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 7AC631F000D9;
	Sun, 27 Dec 2026 06:30:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798353044;
	bh=yRugAGSl3W/V+bcxznr6uq1VndZvjMfwsKfjNSIM8b4=;
	h=From:To:Cc:Subject:Date;
	b=X6/kLju3fUrxWvv793q1FCcI92LOVAUM42CvH8ckvq1OzqqMK0eeF+CuPaVtBNDSK
	 FpGZN9+/a2O3Y+y2FrfNxm3oMFWK8qTBff8opkZmFaqc4tf3C5YXZK8uZYi3AQr3d6
	 zWTRyTa3nMoSB46pNTbHp1BNTsoqWdyYK3aSi5/3aN5jzS0CPQEjbwKr58NuXTfyg6
	 KuyGI46KnB4MAhFKdVtgTP8Xx2XJ7dWn/hH+cKfh/AjDUqbi9j7ZOD7jW+GM3A1S5r
	 /tMolXCygk7RS2v5Wh9COr4VW/NP2/4P2+MyGvA4te7Lzs0jQZLrYrZck7tHz5u26K
	 nveol4gbi4gJg==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] sched/core: Avoid copying uninitialized padding in set_load_weight()
Message-ID: <4e4a3f6c-f530-439e-a3e1-5fb78392643d@mail.kernel.org>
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
Date: Sun, 27 Dec 2026 06:30:44 +0000 (UTC)

On 64-bit architectures, struct load_weight has 4 bytes of trailing padding
after u32 inv_weight due to the alignment of unsigned long weight. In
set_load_weight(), the stack-allocated struct load_weight lw is left
uninitialized and only its weight and inv_weight fields are written. When
update_load is false (as in sched_fork()) or p->sched_class->reweight_task
is NULL (as when __sched_setscheduler() calls __setscheduler_params()
before updating p->sched_class, since only fair_sched_class and
ext_sched_class implement reweight_task), the else branch executes
p->se.load = lw and copies the 4 uninitialized padding bytes into
task_struct. When userspace reads /proc/kcore, read_kcore_iter() appends
the NT_TASKSTRUCT ELF note via append_kcore_note() by copying raw bytes of
current and copies the note buffer to userspace with copy_to_iter(),
leaking those uninitialized bytes and triggering a KMSAN kernel-infoleak.

Zero-initialize lw at declaration in set_load_weight() and replace the
whole-struct assignment p->se.load = lw with explicit field assignments for
weight and inv_weight. Assigning the fields individually avoids writing
uninitialized padding bytes into p->se.load regardless of compiler
behavior, and zero-initializing lw ensures no uninitialized padding is
present in the struct passed by pointer to reweight_task(). No callers,
struct layouts, or locking rules are affected.

Fixes: d32960528702 ("sched/fair: set_load_weight() must also call
reweight_task() for SCHED_IDLE tasks")
Cc: stable@vger.kernel.org

Fixes: d32960528702 ("sched/fair: set_load_weight() must also call reweight_task() for SCHED_IDLE tasks")
Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon syzbot
Reported-by: syzbot+fea86cb83b1b18a2ed54@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=fea86cb83b1b18a2ed54
Link: https://syzkaller.appspot.com/ai_job?id=ad70c6a1-4fd7-497a-b772-5f5215c20604
To: "Juri Lelli" <juri.lelli@redhat.com>
To: <linux-kernel@vger.kernel.org>
To: "Ingo Molnar" <mingo@redhat.com>
To: "Peter Zijlstra" <peterz@infradead.org>
To: "Vincent Guittot" <vincent.guittot@linaro.org>
To: "Tejun Heo" <tj@kernel.org>
Cc: "Ben Segall" <bsegall@google.com>
Cc: "Dietmar Eggemann" <dietmar.eggemann@arm.com>
Cc: "K Prateek Nayak" <kprateek.nayak@amd.com>
Cc: "Mel Gorman" <mgorman@suse.de>
Cc: "Steven Rostedt" <rostedt@goodmis.org>
Cc: "Valentin Schneider" <vschneid@redhat.com>

---
diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 4fa1c4b37..80146df25 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -1565,7 +1565,7 @@ int tg_nop(struct task_group *tg, void *data)
 void set_load_weight(struct task_struct *p, bool update_load)
 {
 	int prio = p->static_prio - MAX_RT_PRIO;
-	struct load_weight lw;
+	struct load_weight lw = {};
 
 	if (task_has_idle_policy(p)) {
 		lw.weight = scale_load(WEIGHT_IDLEPRIO);
@@ -1579,10 +1579,12 @@ void set_load_weight(struct task_struct *p, bool update_load)
 	 * SCHED_OTHER tasks have to update their load when changing their
 	 * weight
 	 */
-	if (update_load && p->sched_class->reweight_task)
+	if (update_load && p->sched_class->reweight_task) {
 		p->sched_class->reweight_task(task_rq(p), p, &lw);
-	else
-		p->se.load = lw;
+	} else {
+		p->se.load.weight = lw.weight;
+		p->se.load.inv_weight = lw.inv_weight;
+	}
 }
 
 #ifdef CONFIG_UCLAMP_TASK


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
This is an AI-generated patch subject to moderation.
Reply with '#syz upstream' to Sign-off the patch as a human author
and send it to the upstream kernel mailing lists.
Reply with '#syz reject' to reject it ('#syz unreject' to undo).
Reply with '#syz hold' to stop reporting the bug further ('#syz unhold' to undo).

See https://goo.gle/syzbot-ai-patches for information about AI-generated patches.
You can comment on the patch as usual, syzbot will try to address
the comments and send a new version of the patch if necessary.
syzbot engineers can be reached at syzkaller@googlegroups.com.
