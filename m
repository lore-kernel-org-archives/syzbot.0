Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798588874;
	b=yMWjhozILSt1aN3veJ8BTEKcpiCDERE2Agb/Y0sP142EdYDs41hu63NBUDK+E6Kv7iUO
	 L3YFqgj1D26kxjBumcepw4b94GxVFe5LjeWLvkuduXDM0y15dsjAZhbtzD0a2itnCxwIN
	 ZXfeMrmFWeRU1iH9Z7IJXaW8rafsiGv0UFGFt3KszCWkMbF7I8e0JQZEJ3uuzN/7+SgdK
	 q0eVcBFPUsW89yaxzbsKcG6Aw3frAQAGyirPLbdDw6krnKxNh49DvvWRvtMoUm0yP12PB
	 JL4AAyKM8giuVpSDlc4DqgeEpt+icEpvjdTcXoBESrhHUPpGjbZ2l7t2SvX9ruIeaSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798588874;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=8TiBSgii6xguECnXnT4kehN7bjf1DngZKoLoQ4dfmJ0=;
	b=Ei39kXPDNvinIX1kouqBUQoNjGWcBIbz8N9fKH0AI7Zm1dGmeghSkDbRPVfN1ahxvWLc
	 nWyG00vP7ZXIh85bv6FOnn+5f8bAgAY7a0fFDA5OGsE21c1oJXwKQo8FyM/AJ/WhhdN1H
	 Xecyue7zsBZN+mdj74HoHe5FrOSABHuQwD2Bm6JHGkSlsLDGfKKCR4w5zOFA3IxnfEBBL
	 mrZ2blC90P8OeXaXxW0bQL/LJMCmm6QP54BnN6SJP5mXnwgyUA+3OLiCIOdQuR1DQJ0Si
	 qvFgB4j3F41dWXeITQ16vBHdmxLSX86TAR1wb5rbdaTvhevNK4UWx8+XGRmpG+YBfWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Aj/R3Ks+";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 34EF5606A686
	for <syzbot@lists.linux.dev>; Wed, 30 Dec 2026 00:01:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aj/R3Ks+
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 9B1B21F000D9;
	Wed, 30 Dec 2026 00:01:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798588873;
	bh=8TiBSgii6xguECnXnT4kehN7bjf1DngZKoLoQ4dfmJ0=;
	h=From:To:Cc:Subject:Date;
	b=Aj/R3Ks+tT1FG6AR1DOtHorFiC3zEzIh9h8fICrHwGARF1aPecPCJCcE/XUmYfjHV
	 lPxoxZbbRwBIdQNnE09QZnG7D8wzRuI6dObBvHEcu5Y/npHkWWXWxjR9V3rSOgyvae
	 hmo2XA55A9qDhf60MkCckCyLj/jW+4azaZH7125wv3lKnA5VDkPV1Am/h56rUSlptX
	 kQTYyp1bpsyFXA+9ZeIIV5TlJHSZp6XORBf8zuSwqf4HDeCejPY+C9+5RenJK3rQsz
	 3TIPo8rasNMp296+YpZbkG6+g5fFYU7Lwxnk5X5ztOr4Mxun0obmrClvDOFNorpb9W
	 NHwXSoezNfdKA==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] nvme-tcp: reclassify socket before connecting
Message-ID: <618a1743-5d6d-4a32-8dd2-9906ac2f2b12@mail.kernel.org>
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
Date: Wed, 30 Dec 2026 00:01:13 +0000 (UTC)

Commit 447a7a3026eda85ac2738cbe6ee5ab066a39dad0 ("nvme-tcp: delay
nvme_tcp_reclassify_socket()") moved nvme_tcp_reclassify_socket() in
nvme_tcp_alloc_queue() until after kernel_connect() and
nvme_tcp_start_tls() to avoid a lockdep circular dependency involving tlshd
on TLS queues. However, once kernel_connect() completes, the socket is
hashed and exposed to concurrent softirq packet and timer processing, which
can acquire sk->sk_lock.slock via bh_lock_sock*(). Calling
nvme_tcp_reclassify_socket() at that point triggers
WARN_ON_ONCE(!sock_allow_reclassification(sk)) when softirq holds slock,
and even when the check passes, sock_lock_init_class_and_name() races with
softirq by reinitializing the live socket lock state and lockdep metadata.

Move nvme_tcp_reclassify_socket() back to immediately after
sk_net_refcnt_upgrade() in nvme_tcp_alloc_queue(), before kernel_bind() and
kernel_connect(), while the socket is still unhashed and private so slock
and sk_lock are initialized once. To keep the TLS lockdep cycle prevented
without delaying slock initialization, introduce a separate
nvme_tcp_tls_sk_key array and pass a tls flag into
nvme_tcp_reclassify_socket() so TLS queues use nvme_tcp_tls_sk_key during
the handshake while non-TLS queues use nvme_tcp_sk_key immediately. After
nvme_tcp_start_tls() succeeds, call the new
nvme_tcp_reclassify_tls_sk_lock() helper, which acquires lock_sock(sk) and
spin_lock_bh(&sk->sk_lock.slock) and switches sk->sk_lock.dep_map to
nvme_tcp_sk_key via lock_set_class(), preserving slock and updating the
held lock class safely against BH activity. Add a small
nvme_tcp_sk_class_idx() helper, shared name tables, and the matching
CONFIG_DEBUG_LOCK_ALLOC=n stub.

The same nvme_tcp_sk_name string pointer is intentionally shared between
nvme_tcp_tls_sk_key and nvme_tcp_sk_key. Process-context callers of
lock_sock_nested() call mutex_acquire(&sk->sk_lock.dep_map, ...) before
acquiring sk->sk_lock.slock, and lockdep_init_map_type() updates lock->name
and lock->key with separate stores. Sharing the name pointer prevents a
concurrent caller from observing a mismatched name and key pair and
triggering the class name mismatch warning in look_up_lock_class().

Fixes: 447a7a3026ed ("nvme-tcp: delay nvme_tcp_reclassify_socket()")
Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+54be31318c91ba8d5cc3@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=54be31318c91ba8d5cc3
Link: https://syzkaller.appspot.com/ai_job?id=c19bfb55-0e55-4a7e-af70-8b777347507d
To: "Jens Axboe" <axboe@kernel.dk>
To: "Christoph Hellwig" <hch@lst.de>
To: "Keith Busch" <kbusch@kernel.org>
To: <linux-nvme@lists.infradead.org>
To: "Sagi Grimberg" <sagi@grimberg.me>
To: "Eric Dumazet" <edumazet@google.com>

---
diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
index 8a5040b3c..9e3d50e7b 100644
--- a/drivers/nvme/host/tcp.c
+++ b/drivers/nvme/host/tcp.c
@@ -223,34 +223,77 @@ static int nvme_tcp_try_send(struct nvme_tcp_queue *queue);
  * user-space socket API use.
  */
 static struct lock_class_key nvme_tcp_sk_key[2];
+static struct lock_class_key nvme_tcp_tls_sk_key[2];
 static struct lock_class_key nvme_tcp_slock_key[2];
 
-static void nvme_tcp_reclassify_socket(struct socket *sock)
-{
-	struct sock *sk = sock->sk;
+static const char * const nvme_tcp_sk_name[2] = {
+	"sk_lock-AF_INET-NVME",
+	"sk_lock-AF_INET6-NVME",
+};
 
-	if (WARN_ON_ONCE(!sock_allow_reclassification(sk)))
-		return;
+static const char * const nvme_tcp_slock_name[2] = {
+	"slock-AF_INET-NVME",
+	"slock-AF_INET6-NVME",
+};
 
+static int nvme_tcp_sk_class_idx(struct sock *sk)
+{
 	switch (sk->sk_family) {
 	case AF_INET:
-		sock_lock_init_class_and_name(sk, "slock-AF_INET-NVME",
-					      &nvme_tcp_slock_key[0],
-					      "sk_lock-AF_INET-NVME",
-					      &nvme_tcp_sk_key[0]);
-		break;
+		return 0;
 	case AF_INET6:
-		sock_lock_init_class_and_name(sk, "slock-AF_INET6-NVME",
-					      &nvme_tcp_slock_key[1],
-					      "sk_lock-AF_INET6-NVME",
-					      &nvme_tcp_sk_key[1]);
-		break;
+		return 1;
 	default:
 		WARN_ON_ONCE(1);
+		return -1;
 	}
 }
+
+static void nvme_tcp_reclassify_socket(struct socket *sock, bool tls)
+{
+	struct lock_class_key *sk_key;
+	struct sock *sk = sock->sk;
+	int idx;
+
+	if (WARN_ON_ONCE(!sock_allow_reclassification(sk)))
+		return;
+
+	idx = nvme_tcp_sk_class_idx(sk);
+	if (idx < 0)
+		return;
+
+	/*
+	 * TLS queues use a separate sk_lock key during the handshake so that
+	 * GFP_KERNEL allocations made by tlshd under lock_sock() cannot form a
+	 * lockdep cycle with fs_reclaim -> q_usage_counter -> nvme_tcp_sk_key.
+	 * The slock class is safe to assign here while the socket is unhashed.
+	 */
+	sk_key = tls ? nvme_tcp_tls_sk_key : nvme_tcp_sk_key;
+	sock_lock_init_class_and_name(sk, nvme_tcp_slock_name[idx],
+				      &nvme_tcp_slock_key[idx],
+				      nvme_tcp_sk_name[idx],
+				      &sk_key[idx]);
+}
+
+static void nvme_tcp_reclassify_tls_sk_lock(struct socket *sock)
+{
+	struct sock *sk = sock->sk;
+	int idx;
+
+	idx = nvme_tcp_sk_class_idx(sk);
+	if (idx < 0)
+		return;
+
+	lock_sock(sk);
+	spin_lock_bh(&sk->sk_lock.slock);
+	lock_set_class(&sk->sk_lock.dep_map, nvme_tcp_sk_name[idx],
+		       &nvme_tcp_sk_key[idx], 0, _THIS_IP_);
+	spin_unlock_bh(&sk->sk_lock.slock);
+	release_sock(sk);
+}
 #else
-static void nvme_tcp_reclassify_socket(struct socket *sock) { }
+static void nvme_tcp_reclassify_socket(struct socket *sock, bool tls) { }
+static void nvme_tcp_reclassify_tls_sk_lock(struct socket *sock) { }
 #endif
 
 static inline struct nvme_tcp_ctrl *to_tcp_ctrl(struct nvme_ctrl *ctrl)
@@ -2137,6 +2180,7 @@ static int nvme_tcp_alloc_queue(struct nvme_ctrl *nctrl, int qid,
 {
 	struct nvme_tcp_ctrl *ctrl = to_tcp_ctrl(nctrl);
 	struct nvme_tcp_queue *queue = &ctrl->queues[qid];
+	bool tls = nvme_tcp_tls_configured(nctrl) && pskid;
 	int ret, rcv_pdu_size;
 	struct file *sock_file;
 
@@ -2163,6 +2207,7 @@ static int nvme_tcp_alloc_queue(struct nvme_ctrl *nctrl, int qid,
 		return PTR_ERR(sock_file);
 
 	sk_net_refcnt_upgrade(queue->sock->sk);
+	nvme_tcp_reclassify_socket(queue->sock, tls);
 
 	/* Single syn retry */
 	tcp_sock_set_syncnt(queue->sock->sk, 1);
@@ -2242,14 +2287,13 @@ static int nvme_tcp_alloc_queue(struct nvme_ctrl *nctrl, int qid,
 	}
 
 	/* If PSKs are configured try to start TLS */
-	if (nvme_tcp_tls_configured(nctrl) && pskid) {
+	if (tls) {
 		ret = nvme_tcp_start_tls(nctrl, queue, pskid);
 		if (ret)
 			goto err_init_connect;
+		nvme_tcp_reclassify_tls_sk_lock(queue->sock);
 	}
 
-	nvme_tcp_reclassify_socket(queue->sock);
-
 	ret = nvme_tcp_init_connection(queue);
 	if (ret)
 		goto err_init_connect;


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
