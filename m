Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797886238;
	b=Mr9aQ7Ry4HumK1Ivy/YEdZpy1FkCTHVfIzetOz8rExT0QSDIHi97fANazQnG2pf8TqvN
	 OvYnt0WcwXOTfdZVmA4wBOHWui6aSZIani6Vb8y+je/Wve1HWVSj0Zg4dX4vfzTAytyd9
	 xTha69S7IaOMQQdpxlLVtIGC6nV/HHPcue+fUfTYiGB2MTwdeGgDwElUba3udQPrLMiJq
	 F0df3Jf6gqaI5uP+YD41ksZEhImnfxShO1QjGleUkjY8QgJm7gqq05/K1gXxltRwbyjQj
	 ANr5K5rkeFQprHiMPmwQjfDVbxzh1yNk1MlnE4lXAwXdUJ1dRwZxCdXNcnnm0rywN7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797886238;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=Ie0aRHh9Pw9F6yo3Jb8EerLBLXXfZUqYjSqgLa8haoA=;
	b=fEeoWhYQUn8dM9XggvpVSHrHiOyNjJwfrtrrTP264W4yXlOpa/lho8kXuOZNaO0AchKn
	 I0NB8pzbjW/rlyHuQpUtWMngZOVr4+RmHbsyqG42EAV8fk/fLlQZKTU81W658m/glgzCe
	 8rJ/nEudJm0/dbkGFbgFRZ6nvb8Kf0zcCKMC49QI9f3BOv8Jp2ShiBGc5kcSg0PtukM3v
	 P3GqkdvqQdjIwgUF0XUtOH08WT47jezEk2Az3Dei+BTCe39hJRL1HJ1jBJddZlJAdsllB
	 vI5dTYAenlfk6ZwT+H9oaQP6LcofW/udaqP+oORSPYAVGLpfXqgrMYcP4JBT0RBu5yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M2GdnuuB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 7DF41606A31A
	for <syzbot@lists.linux.dev>; Mon, 21 Dec 2026 20:50:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M2GdnuuB
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 46F651F000D9;
	Mon, 21 Dec 2026 20:50:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797886238;
	bh=Ie0aRHh9Pw9F6yo3Jb8EerLBLXXfZUqYjSqgLa8haoA=;
	h=From:To:Cc:Subject:Date;
	b=M2GdnuuBs2K/yv4GdBEcBbKyFnORZi5s8bRlQPh8XyD/ioyAXW+T3k+nIWkiOoTT5
	 s6Pgj9vq9RmXkKCXANB+dt6tW8E9CORxg/iHfDpsPFsz1DgxZzIO09vUw3coT+7CTM
	 iCb0dcNY2Hkk7Xv4bTsX7L61OoHePRX1/IkzTWWCc43Dr8CpcWxDwFrg/kDDRZtOGF
	 208Uw885YT3q0qKBwKmXHN5fxhoOrjnt9qgC8i303kIivJye2jjf6USjo0q8kzcQfA
	 VSJDEHaZFGYw7TF0QnGvhHS6x/k+EhydXRqWk3ZGLKnD8bk2ZAT4BfoNFfXpcp65vo
	 u0N/94Sk+SKLA==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] mm/mglru: serialize capability updates in enabled_store()
Message-ID: <b26918fa-7319-44e0-b776-82f5e259611c@mail.kernel.org>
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
Date: Mon, 21 Dec 2026 20:50:38 +0000 (UTC)

Concurrent writes to /sys/kernel/mm/lru_gen/enabled through separate open
file descriptors can run enabled_store() simultaneously because
kernfs_fop_write_iter() only serializes writes per open file via of->mutex.
In enabled_store(), only updates to lru_gen_caps[LRU_GEN_CORE] are
protected by state_mutex inside lru_gen_change_state(), while
lru_gen_caps[LRU_GEN_MM_WALK] and lru_gen_caps[LRU_GEN_NONLEAF_YOUNG] are
toggled with static_branch_enable() and static_branch_disable() without any
common lock. Both static_key_enable() and static_key_disable() only acquire
cpus_read_lock(), so an enable and a disable call on the same key can race.
While static_key_enable_cpuslocked() holds jump_label_lock() and runs
jump_label_update(), it temporarily sets key->enabled to -1; a concurrent
static_key_disable_cpuslocked() reads that -1 before taking
jump_label_lock(), triggers the WARNING at kernel/jump_label.c:234
("atomic_read(&key->enabled) != 0"), and returns early without disabling
the key. Concurrent writers can also interleave across the loop and leave
lru_gen_caps[] in a state matching neither write.

Move state_mutex out of lru_gen_change_state() to file scope as
lru_gen_state_mutex, include linux/cleanup.h, and hold
guard(mutex)(&lru_gen_state_mutex) in enabled_store() after input parsing
across the entire NR_LRU_GEN_CAPS loop. In lru_gen_change_state(), replace
the inner lock and unlock calls with
lockdep_assert_held(&lru_gen_state_mutex), and move the enabled ==
lru_gen_enabled() early return ahead of cgroup_lock(), cpus_read_lock(),
and get_online_mems() so those locks are skipped when LRU_GEN_CORE is
unchanged.

Removing the inner lock from lru_gen_change_state() ensures
lru_gen_state_mutex always nests outside cgroup_lock(), cpus_read_lock(),
and get_online_mems(), avoiding a lock-ordering inversion with the static
branch helpers that acquire cpus_read_lock() and jump_label_lock().
enabled_store() is the only caller of lru_gen_change_state(), and no other
code modifies lru_gen_caps[].

Fixes: 354ed5974429 ("mm: multi-gen LRU: kill switch")
Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon syzbot
Reported-by: syzbot+01c0f0a7b806c3afd3c2@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=01c0f0a7b806c3afd3c2
Link: https://syzkaller.appspot.com/ai_job?id=25412355-e61d-429f-8f51-8754aec100a9
To: "Andrew Morton" <akpm@linux-foundation.org>
To: "Johannes Weiner" <hannes@cmpxchg.org>
To: "Kairui Song" <kasong@tencent.com>
To: <linux-mm@kvack.org>
To: "Yu Zhao" <yuzhao@google.com>
Cc: "Axel Rasmussen" <axelrasmussen@google.com>
Cc: "Barry Song" <baohua@kernel.org>
Cc: "Baolin Wang" <baolin.wang@linux.alibaba.com>
Cc: "Baoquan He" <baoquan.he@linux.dev>
Cc: "Michal Hocko" <mhocko@kernel.org>
Cc: "Qi Zheng" <qi.zheng@linux.dev>
Cc: "Shakeel Butt" <shakeel.butt@linux.dev>
Cc: "Wei Xu" <weixugc@google.com>
Cc: "Yuanchu Xie" <yuanchu@google.com>

---
diff --git a/mm/vmscan.c b/mm/vmscan.c
index a44cdbb30..ca2860ccb 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -59,6 +59,7 @@
 #include <linux/mmu_notifier.h>
 #include <linux/parser.h>
 #include <linux/swap_ops.h>
+#include <linux/cleanup.h>
 
 #include <asm/tlbflush.h>
 #include <asm/div64.h>
@@ -5577,19 +5578,20 @@ static bool drain_evictable(struct lruvec *lruvec)
 	return true;
 }
 
+static DEFINE_MUTEX(lru_gen_state_mutex);
+
 static void lru_gen_change_state(bool enabled)
 {
-	static DEFINE_MUTEX(state_mutex);
-
 	struct mem_cgroup *memcg;
 
+	lockdep_assert_held(&lru_gen_state_mutex);
+
+	if (enabled == lru_gen_enabled())
+		return;
+
 	cgroup_lock();
 	cpus_read_lock();
 	get_online_mems();
-	mutex_lock(&state_mutex);
-
-	if (enabled == lru_gen_enabled())
-		goto unlock;
 
 	static_branch_enable_cpuslocked(&lru_switch);
 
@@ -5626,8 +5628,6 @@ static void lru_gen_change_state(bool enabled)
 
 	static_branch_disable_cpuslocked(&lru_switch);
 
-unlock:
-	mutex_unlock(&state_mutex);
 	put_online_mems();
 	cpus_read_unlock();
 	cgroup_unlock();
@@ -5688,6 +5688,8 @@ static ssize_t enabled_store(struct kobject *kobj, struct kobj_attribute *attr,
 	else if (kstrtouint(buf, 0, &caps))
 		return -EINVAL;
 
+	guard(mutex)(&lru_gen_state_mutex);
+
 	for (i = 0; i < NR_LRU_GEN_CAPS; i++) {
 		bool enabled = caps & BIT(i);
 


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
