Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563014;
	b=1lDWr6EUMJDDh+VtrMOgCOQOyhr/AF13xzDfzD4Q9VSyXugkV8XuVRsL6gpxnIohhWXg
	 Bo2gbIGwZhJYqarpWuQATtoISikAIYvsK5MLzEdQsAay3E6MaQ0OUjlMvDodz2LWxMw9f
	 QSVYzvw9ZfbZdGrCMZA4BnzJJNmVClkzN8Xam0udw8EpktFiioH1MzvQJqwSiA4fDEnsk
	 vMbD5aeToIpLUkQod7vLkwZwi7wIvTTs2hSVPW1TI983rCcRCV0E6EXAECb27ObOgWKSH
	 dukBwl1AM566RIa8gGs7h1Osf+KMlzDRws9vFcXgu+DPO30oHRxxxCZWJFvzFV4sESg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563014;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=YDV716AHgU2+vUeW0XKTPB1ZhkqmrVy8YYbBpp64eig=;
	b=UM2WiEsXLnEZR7OvBM2jj8mykt511YP3bHWANFY+wZsZPgZAZ8O0g+lSzCb3hj5G1kuB
	 1qCC4cnEo72oX+SWKOaaKjxd8pK3ETlE782+mc9rv8yDz3hEvu2h7mInDS6iQ34IOFV/Q
	 5+24Gm5+CVy9cIzlYVHz0VkQzILsjmXhfdKVD0gJkXBwtlNdxm0IS1uEk96iwfO1o/kmr
	 8BfuXRuraajLuRmxAUUHz5C1QLjpzHgtVJInYEB50K3FQtb0bxKluCSPgfCI1+mwwXjQN
	 5lYN8+EnF4o96BEEXKSbxalPLbuoF3mF6hFQJMsQwYmEwemVO++095T4ET0sQKCNJlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XzCGwOHg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 6FC1C606A335
	for <syzbot@lists.linux.dev>; Tue, 29 Dec 2026 16:50:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XzCGwOHg
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id D04431F000DB;
	Tue, 29 Dec 2026 16:50:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798563014;
	bh=YDV716AHgU2+vUeW0XKTPB1ZhkqmrVy8YYbBpp64eig=;
	h=From:To:Cc:Subject:Date;
	b=XzCGwOHgBEOo7Ijxs+xZnFEEbi1R+s7nY9sTiXDE2FHvaO0UlisGtiI4YoyltJkdo
	 9FB0COq4IIQtd9jiY8Bb7k/FLHmDkY5Ag/lvhLBQNg18yx6dOnQrC0yX9mLujJXqV5
	 Q9GY/GJcCoVTqmpvdVCI2Ks93skpf+A1lozp2fddV5m4CCt5ZFOyIZCA9KJekcV6l7
	 fROVbMMfabW+EL7DAdd6azGjYs3qZH/qxEjCYxhYoj3tJdD8fFS2DLJ6mz2u6Y4ERs
	 OneBipUNBXhfwhaAzIIA5ehihN8zfHzC3mXeVgzUG89pfZIdM0/BV45nQAuO2HxVi1
	 FhCNQ1plLC0Ag==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: krystianmkaniewski@gmail.com, nogikh@google.com, syzbot@lists.linux.dev
Subject: [PATCH RFC v2] mm/mglru: serialize capability updates in enabled_store()
Message-ID: <019f2f37-381e-4321-a2fc-9382cd5005ff@mail.kernel.org>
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
Date: Tue, 29 Dec 2026 16:50:13 +0000 (UTC)

Concurrent writes to /sys/kernel/mm/lru_gen/enabled through separate open
file descriptors can run enabled_store() simultaneously because
kernfs_fop_write_iter() only serializes writes per open file via of->mutex.
Only updates to lru_gen_caps[LRU_GEN_CORE] are protected by state_mutex
inside lru_gen_change_state(), while lru_gen_caps[LRU_GEN_MM_WALK] and
lru_gen_caps[LRU_GEN_NONLEAF_YOUNG] are toggled with static_branch_enable()
and static_branch_disable() without any common lock, so concurrent writers
can interleave across the loop and leave lru_gen_caps[] in a mixed state
matching neither write (for example, concurrent "y" and "1" writes leaving
0x0005).

Both static_key_enable() and static_key_disable() acquire jump_label_lock()
on their slow path, and only their fast checks of key->enabled run without
it. While static_key_enable_cpuslocked() holds jump_label_lock() and runs
jump_label_update(), it temporarily sets key->enabled to -1. After commit
09d9c14d8428 ("jump_label: Add static_key_batch API"), a concurrent
static_key_disable_cpuslocked() observing that transient -1 waits on
jump_label_mutex and disables the key rather than warning and returning
early, leaving the mixed capability state above as the remaining bug in
current kernels. However, kernels without commit 09d9c14d8428 (including
7.4 and stable trees with MGLRU) still hit the WARN_ON_ONCE() in
static_key_disable_cpuslocked() ("atomic_read(&key->enabled) != 0") and
lose the disable. This same warning was previously reported on the mailing
lists in March 2024 by Yue Sun and xingwei lee
(https://lore.kernel.org/all/CAEkJfYNNZftjpYBpnH4tEnm82orKtQ6SQn9i3sg7YNO-Df3tSQ@mail.gmail.com/),
where Jason Baron suggested extending state_mutex in mm/vmscan.c.

Hold lru_gen_state_mutex across the whole update in enabled_store() so that
it nests outside cgroup_lock(), cpus_read_lock(), and get_online_mems(),
avoiding a lock-ordering inversion with the static branch helpers that
acquire cpus_read_lock() and jump_label_lock(). In lru_gen_change_state(),
assert and annotate with __must_hold() that lru_gen_state_mutex is held,
and check for unchanged LRU_GEN_CORE state before acquiring those locks so
they are skipped when nothing changes. enabled_store() is the only caller
of lru_gen_change_state(), and no other code modifies lru_gen_caps[].

Fixes: 354ed5974429 ("mm: multi-gen LRU: kill switch")
Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+01c0f0a7b806c3afd3c2@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=01c0f0a7b806c3afd3c2
Link: https://syzkaller.appspot.com/ai_job?id=6a28b5bf-929e-408c-8115-356f98db2874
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
Cc: <stable@vger.kernel.org>

---
v2:
- Added __must_hold(&lru_gen_state_mutex) annotation to
lru_gen_change_state()
- Rewrote the commit description to reflect commit 09d9c14d8428, correct
the description of static_key locking, drop diff restatement, and mention
the March 2024 mailing list report

v1:
https://lore.kernel.org/all/b26918fa-7319-44e0-b776-82f5e259611c@mail.kernel.org/T/
---
diff --git a/mm/vmscan.c b/mm/vmscan.c
index a44cdbb30..8a18e0cbc 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -59,6 +59,7 @@
 #include <linux/mmu_notifier.h>
 #include <linux/parser.h>
 #include <linux/swap_ops.h>
+#include <linux/cleanup.h>
 
 #include <asm/tlbflush.h>
 #include <asm/div64.h>
@@ -5577,19 +5578,21 @@ static bool drain_evictable(struct lruvec *lruvec)
 	return true;
 }
 
+static DEFINE_MUTEX(lru_gen_state_mutex);
+
 static void lru_gen_change_state(bool enabled)
+	__must_hold(&lru_gen_state_mutex)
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
 
@@ -5626,8 +5629,6 @@ static void lru_gen_change_state(bool enabled)
 
 	static_branch_disable_cpuslocked(&lru_switch);
 
-unlock:
-	mutex_unlock(&state_mutex);
 	put_online_mems();
 	cpus_read_unlock();
 	cgroup_unlock();
@@ -5688,6 +5689,8 @@ static ssize_t enabled_store(struct kobject *kobj, struct kobj_attribute *attr,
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
