Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798587944;
	b=XKmwFqsGYQmjIcGBqBF3X9s03NLz1+j/yNlyzzeP0byT0WcT97lHStU7a8K3nik0y/v6
	 Ien/FVqv/wbhZWdmVJ4L/6gXlRPt26lIGfTxvP2o+ZDc5dtxo163aPh1HALb4q7k/17kh
	 tDNCZc22oMtUSp5hHaQCtrYwthUp+O3bYRqY8OBa86MeBRbSXgSJbwSmzP7SC+N9E8MmI
	 NcVc47oNvzHWazR8M+MlYNHV+xRM1zuGT6rXZ3vrTiHL8WJzsswdjyS1lTk/QDLWBvlc/
	 xKLN+OxaMoB9qBdH2+Ct4pjWHYewus7qz/vRy878oXoQ4tojt3qpz9GBe57IuYEHJbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798587944;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=GJwHG7qVmACDymn4/8fc9IhAJulLpXfSTn82aMmVh+0=;
	b=YPmbpUb6INBVLhOQEetV7Ba0CJfACUR6JPLSmG3bjjt+1GJCKjo+09d25lcEVC8fty1j
	 hlhu1rpWI/satanm6P9TesBRD4tSbvZvYbfgHHcv6XEtjXnUZNOsGGnnwLVDhEG/Wghms
	 r94WcQVgtrXcxpMNvkrD25eMwerIJ6D7X+MU1K7cJUa6GRbujjus8Xvhv/9V7hukXjP2a
	 X2aZaj2XoHT9CW40oJS+ijhOlSjQYKRTZZ+NUJbKF9yz9WljKwumcwLwSMqYlUJ5vLoan
	 coYcN8VLccM/SVdmobogi2JzrV+3zWf63yL7SLbBKLLtPrD9L9p9B6575Dg2nPSPAAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bbf26IVn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id E71B9606A31F
	for <syzbot@lists.linux.dev>; Tue, 29 Dec 2026 23:45:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bbf26IVn
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 6B70B1F000D9;
	Tue, 29 Dec 2026 23:45:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798587943;
	bh=GJwHG7qVmACDymn4/8fc9IhAJulLpXfSTn82aMmVh+0=;
	h=From:To:Cc:Subject:Date;
	b=bbf26IVnAkcg8uVo718z3Lcxu6kPiJgmkEjRZhoKVpI9cPvNABn75+kYvwB/YVbOo
	 K+bZqbjIc5EnrUDWFhIUGdhHJIo/sg9TwV0FeRDmsWYyu+9KJKQwMlsZzRCITM4xrl
	 2IRgSXDMwc1BfNQS3nlBw2RcZ993qMT6ehite49zuKzIr8R7Dsj1S1W0skLPYYsnnY
	 Q8WrrjuN1N5qqYUWb0xpBEjPt6ywro+sRtaFasbqOJLAUDveNc8+DOSgTATAeKwbDM
	 Ql6G1+ePZH/Wj0gGuj+nZxHNNyh2ZQJP0LJLmfQMQMwD+fAFa/Xl7hp+2bZFjpvB9c
	 kqJgFLUO49mwA==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] nbd: use lock_set_class() to reclassify socket locks
Message-ID: <47f67f4c-73c3-4c07-9aaf-3833dce38fb2@mail.kernel.org>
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
Date: Tue, 29 Dec 2026 23:45:43 +0000 (UTC)

nbd_reclassify_socket() calls sock_lock_init_class_and_name() on a live,
userspace-accessible socket passed in by file descriptor, guarded only by
sock_allow_reclassification(). Because sock_allow_reclassification()
performs an unlocked snapshot check of sk->sk_lock.owned and
sk->sk_lock.slock, a concurrent caller (such as sendmsg()) or softirq
handler can acquire the socket lock after the check passes.
sock_lock_init_class_and_name() then re-initializes the entire runtime
socket_lock_t structure, resetting sk->sk_lock.owned to 0 and
re-initializing sk->sk_lock.wq and sk->sk_lock.slock while the lock is
held. This triggers the "!sock_owned_by_user_nocheck(sk)" warning in
sock_release_ownership() via release_sock(), breaks socket mutual
exclusion, and can corrupt spinlock and waitqueue state. In addition,
calling sock_lock_init_class_and_name() repeatedly overwrites sk->sk_owner
without dropping the prior module reference, leaking references to
THIS_MODULE.

Replace sock_lock_init_class_and_name() and sock_allow_reclassification()
with lock_set_class() on the held locks. Acquire lock_sock(sk) to serialize
process-context users and reclassify sk->sk_lock.dep_map, then acquire
spin_lock_bh(&sk->sk_lock.slock) to reclassify sk->sk_lock.slock.dep_map
without touching runtime lock or waitqueue state. Preserve the existing
dep_map.name pointers when calling lock_set_class() because
lockdep_init_map_type() updates lock->name before lock->key; changing the
name string allows concurrent callers in look_up_lock_class() to observe a
mismatched name and key pair and trigger lockdep class mismatch warnings.

Return early under lock_sock(sk) if sk->sk_lock.dep_map.key already matches
the target NBD key so reclassification is idempotent, and call
sk_owner_put(sk) before sk_owner_set(sk, THIS_MODULE) to balance module
ownership. Guard nbd_reclassify_socket() with CONFIG_PROVE_LOCKING instead
of CONFIG_DEBUG_LOCK_ALLOC to match the sk_owner helpers and ensure
module-resident lock keys pin THIS_MODULE whenever lockdep proving and
modules are enabled. Reject kernel sockets (sock->sk->sk_kern_sock) with
-EINVAL in nbd_get_socket() so kernel-internal sockets are not reclassified
into NBD classes. Finally, defer nbd_reclassify_socket() until after
validation and allocations succeed in nbd_add_socket() and
nbd_genl_reconnect_sock_cb(), placing the reconnect call after checking
nsock->dead and before acquiring nsock->tx_lock so lockdep does not record
a tx_lock to sk_lock ordering edge.

Fixes: d532cddb6c60 ("nbd: Reclassify sockets to avoid lockdep circular dependency")
Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+4318558a330e9b060621@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=4318558a330e9b060621
Link: https://syzkaller.appspot.com/ai_job?id=863b2234-f0fc-489c-9589-d7443971ebda
To: "Jens Axboe" <axboe@kernel.dk>
To: "Josef Bacik" <josef@toxicpanda.com>
To: <linux-block@vger.kernel.org>
To: <nbd@other.debian.org>
To: "Eric Dumazet" <edumazet@google.com>

---
diff --git a/drivers/block/nbd.c b/drivers/block/nbd.c
index b2b27f90a..3cdcaa626 100644
--- a/drivers/block/nbd.c
+++ b/drivers/block/nbd.c
@@ -1220,6 +1220,13 @@ static struct socket *nbd_get_socket(struct nbd_device *nbd, unsigned long fd,
 	if (!sock)
 		return NULL;
 
+	if (sock->sk->sk_kern_sock) {
+		dev_err(disk_to_dev(nbd->disk), "Unsupported socket: kernel socket.\n");
+		*err = -EINVAL;
+		sockfd_put(sock);
+		return NULL;
+	}
+
 	if (!sk_is_tcp(sock->sk) &&
 	    !sk_is_stream_unix(sock->sk)) {
 		dev_err(disk_to_dev(nbd->disk), "Unsupported socket: should be TCP or UNIX.\n");
@@ -1238,37 +1245,50 @@ static struct socket *nbd_get_socket(struct nbd_device *nbd, unsigned long fd,
 	return sock;
 }
 
-#ifdef CONFIG_DEBUG_LOCK_ALLOC
+#ifdef CONFIG_PROVE_LOCKING
 static struct lock_class_key nbd_key[3];
 static struct lock_class_key nbd_slock_key[3];
 
 static void nbd_reclassify_socket(struct socket *sock)
 {
 	struct sock *sk = sock->sk;
-
-	if (!sock_allow_reclassification(sk))
-		return;
+	struct lock_class_key *skey, *key;
 
 	switch (sk->sk_family) {
 	case AF_INET:
-		sock_lock_init_class_and_name(sk, "slock-AF_INET-NBD",
-					      &nbd_slock_key[0],
-					      "sk_lock-AF_INET-NBD",
-					      &nbd_key[0]);
+		skey = &nbd_slock_key[0];
+		key = &nbd_key[0];
 		break;
 	case AF_INET6:
-		sock_lock_init_class_and_name(sk, "slock-AF_INET6-NBD",
-					      &nbd_slock_key[1],
-					      "sk_lock-AF_INET6-NBD",
-					      &nbd_key[1]);
+		skey = &nbd_slock_key[1];
+		key = &nbd_key[1];
 		break;
 	case AF_UNIX:
-		sock_lock_init_class_and_name(sk, "slock-AF_UNIX-NBD",
-					      &nbd_slock_key[2],
-					      "sk_lock-AF_UNIX-NBD",
-					      &nbd_key[2]);
+		skey = &nbd_slock_key[2];
+		key = &nbd_key[2];
 		break;
+	default:
+		return;
 	}
+
+	lock_sock(sk);
+	if (sk->sk_lock.dep_map.key == key)
+		goto out_release;
+
+	sk_owner_put(sk);
+	sk_owner_set(sk, THIS_MODULE);
+
+	lock_set_class(&sk->sk_lock.dep_map, sk->sk_lock.dep_map.name,
+		       key, 0, _THIS_IP_);
+
+	spin_lock_bh(&sk->sk_lock.slock);
+	lock_set_class(&sk->sk_lock.slock.dep_map,
+		       sk->sk_lock.slock.dep_map.name,
+		       skey, 0, _THIS_IP_);
+	spin_unlock_bh(&sk->sk_lock.slock);
+
+out_release:
+	release_sock(sk);
 }
 #else
 static inline void nbd_reclassify_socket(struct socket *sock) {}
@@ -1296,7 +1316,6 @@ static int nbd_add_socket(struct nbd_device *nbd, unsigned long arg,
 	sock = nbd_get_socket(nbd, arg, &err);
 	if (!sock)
 		return err;
-	nbd_reclassify_socket(sock);
 
 	if (!netlink && !nbd->task_setup &&
 	    !test_bit(NBD_RT_BOUND, &config->runtime_flags))
@@ -1327,6 +1346,8 @@ static int nbd_add_socket(struct nbd_device *nbd, unsigned long arg,
 
 	config->socks = socks;
 
+	nbd_reclassify_socket(sock);
+
 	nsock->fallback_index = -1;
 	nsock->dead = false;
 	mutex_init(&nsock->tx_lock);
@@ -1356,7 +1377,6 @@ static int nbd_genl_reconnect_sock_cb(struct nbd_device *nbd, unsigned long arg)
 	sock = nbd_get_socket(nbd, arg, &err);
 	if (!sock)
 		return err;
-	nbd_reclassify_socket(sock);
 
 	args = kzalloc_obj(*args);
 	if (!args) {
@@ -1370,6 +1390,8 @@ static int nbd_genl_reconnect_sock_cb(struct nbd_device *nbd, unsigned long arg)
 		if (!nsock->dead)
 			continue;
 
+		nbd_reclassify_socket(sock);
+
 		mutex_lock(&nsock->tx_lock);
 		if (!nsock->dead) {
 			mutex_unlock(&nsock->tx_lock);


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
