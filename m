Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045045;
	b=aMUl4LAhBy0Ix4oY9Z5djcyxXX+22wp6Ot7xs1upIUQsplMsJUmKdIeKVvsE7t8gGlZK
	 3ppHyf/aei4CoM31K1tD+oLFnq9tM6uO4CMOZE/dA9Em3fiBR3i40bF4lKZXbvALtEBYx
	 9Z++YvEtj+/V6ozJy4YqO9JLFdhzgwwrFgIo3kFT43Hb1lokJoPiUWCaxs8aXJ5MBWoQM
	 NW2Q+S/BNOKu3h6ajvdxh8E3CRRYg0/R3pqiFCEEnt5ub0twaM7wMt4lQBEKv9LlXOxtt
	 JqRWE6tcT9W9MxN+6989XSCyO3Z2TJGhu7KJ+JCTfa1f4bJrd6S+OATqe3IiR3eZXiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045045;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date;
	bh=w/QrcXtzPFmKNny0y1vDNZB1sZ1LDUhKDXcZ2EMj8vA=;
	b=SEVh8aftIYbSHg212zRPFQoZcQWE2ljYDp6u9gHGyblT+sqj0BfQKBYBWeoTGKkMJuie
	 lmStCYSgteGkMcSSEPXkcPFXtAgghT9AlCM9r2ZLTcFnIFXDO1YlmOtn4RBe12m/lFKzK
	 2rycIWu+AAXBcg155pX+9EwpgDDHok+SLYi7mu44a8Ph/EX3SET5WUXcJ89Q86Yc5eiuU
	 iseXU3ESfoc7ZtP/IVLzX+WSRuZ2uCV/MfoME4tY8e3G5bcjjqpkSKCScc1GwxPvpg8ei
	 QAEgF5YdnkthQxEEjEwaCOrBgbUmXX57oTT/7upq9kmgkhDxCsG6PnTjZ1nmUcrft1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jVgGsABv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id C5F83606A31F
	for <syzbot@lists.linux.dev>; Wed, 23 Dec 2026 16:57:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jVgGsABv
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 8E6381F000DA;
	Wed, 23 Dec 2026 16:57:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798045045;
	bh=w/QrcXtzPFmKNny0y1vDNZB1sZ1LDUhKDXcZ2EMj8vA=;
	h=From:To:Cc:Subject:Date;
	b=jVgGsABvPnTswqnNAtPBKo7v4W1W7wgwwH9hWviMOEOWHNeHedcwStpirRW53DRvb
	 aKy031kbI2ntAz85raXmQsx9Rgn3ASTJyuL6i3W22wy3vzs23F3oMyfrvqkatm8zdx
	 uEC4XvfC4dhomqJVjnZ9N5RdEbMuLgJPRYc88W9zHEx6IsOGf8SrGPZvsvsB/5r8R7
	 HsH5hP/DGbyP1qK0k+QPFEQWhdfpwd8mZYPzGX46Djnjg+cOiALCI0OIyg+RSQYKX5
	 O7RmYWGYl0a6hape6xyHPN/r0drMeXn5FSpceTuseTMVlnOx87+Hz6PKsNkPjULIio
	 /28rgFoRMlPmQ==
From: "syzbot" <syzbot@kernel.org>
To: syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
Subject: [PATCH RFC] RDMA/mad: Disable CQ polling before destroying MAD QPs
Message-ID: <5c5b7187-40aa-4d50-9a30-be703d0af5a6@mail.kernel.org>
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
Date: Wed, 23 Dec 2026 16:57:25 +0000 (UTC)

MAD port teardown in ib_mad_port_close() removes port_priv from port_list,
destroys port_priv->wq, and frees the SMI/GSI QPs with destroy_mad_qp()
before calling ib_free_cq(). Since commit d53e11fdf053 ("IB/mad: use CQ
abstraction"), MAD CQ completions run on the CQ's own workqueue context
(currently IB_POLL_UNBOUND_WORKQUEUE) rather than port_priv->wq, so
destroy_workqueue(port_priv->wq) no longer waits for in-flight completion
callbacks, and ib_free_cq() only cancels cq->work after the QPs are already
freed. Both ib_mad_recv_done() and ib_mad_send_done() check
list_empty_careful(&port_priv->port_list) only once on entry and can
subsequently sleep, for example in agent_send_response() via
ib_create_ah_from_wc(). If teardown frees qp_info->qp in the meantime,
reposting a receive buffer in ib_mad_post_receive_mads() dereferences
qp->device on the freed struct ib_qp in ib_post_recv(), triggering a KASAN
slab-use-after-free read of size 8. The error9 unwind path in
ib_mad_port_open() has the same teardown ordering bug.

Add an RDMA-core-internal ib_disable_cq() helper backed by a new bool
poll_disabled field in struct ib_cq so kernel CQ polling can be disabled
and drained idempotently before destroying QPs, and call it from
ib_free_cq() instead of open-coding the per-poll_ctx teardown. For
IB_POLL_WORKQUEUE and IB_POLL_UNBOUND_WORKQUEUE, ib_disable_cq() uses
disable_work_sync(&cq->work) so completion work cannot be re-armed while
QPs are being destroyed. It also warns and returns on shared pool CQs. Call
ib_disable_cq(port_priv->cq) immediately after removing
port_priv->port_list and before destroy_workqueue(port_priv->wq) and
destroy_mad_qp() in both ib_mad_port_close() and the error9 path of
ib_mad_port_open(). Simply moving ib_free_cq() before destroy_mad_qp() is
not possible because ib_free_cq() requires cq->usecnt to be zero.

Because CQ completions no longer run on port_priv->wq,
unregister_mad_agent()'s flush_workqueue(port_priv->wq) also no longer
synchronizes with an in-flight agent_send_response() sleeping in
ib_create_ah_from_wc() after ib_agent_port_close() unregisters the agent.
Move deref_mad_agent() to mad_priv.h, replace ib_get_agent_port() with
ib_get_agent_mad_agent() to bounds-check qpn and take a reference on
mad_agent_priv->refcount under ib_agent_port_list_lock, and drop that
reference on all exit paths of agent_send_response(). Keeping port_priv->cq
enabled until ib_mad_port_close() runs after ib_agent_port_close() also
ensures unregister_mad_agent() does not deadlock waiting for in-flight send
completions.

Fixes: d53e11fdf053 ("IB/mad: use CQ abstraction")

Fixes: d53e11fdf053 ("IB/mad: use CQ abstraction")
Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+c2c7d938b731e6326713@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=c2c7d938b731e6326713
Link: https://syzkaller.appspot.com/ai_job?id=657ac21f-421f-4206-b145-0f45aa02f811
To: "Jason Gunthorpe" <jgg@ziepe.ca>
To: "Leon Romanovsky" <leon@kernel.org>
To: <linux-rdma@vger.kernel.org>
To: "Christoph Hellwig" <hch@infradead.org>
Cc: "Edward Srouji" <edwards@nvidia.com>
Cc: "Erni Sri Satya Vennela" <ernis@linux.microsoft.com>
Cc: "Jiri Pirko" <jiri@resnulli.us>
Cc: "Li RongQing" <lirongqing@baidu.com>
Cc: "Stefan Metzmacher" <metze@samba.org>
Cc: "Michael Bommarito" <michael.bommarito@gmail.com>
Cc: "Michael Guralnik" <michaelgur@nvidia.com>
Cc: "Patrisious Haddad" <phaddad@nvidia.com>
Cc: "Jiale Yao" <yaojiale02@163.com>

---
diff --git a/drivers/infiniband/core/agent.c b/drivers/infiniband/core/agent.c
index 7847ede21..8d60e1ac4 100644
--- a/drivers/infiniband/core/agent.c
+++ b/drivers/infiniband/core/agent.c
@@ -75,43 +75,53 @@ __ib_get_agent_port(const struct ib_device *device, int port_num)
 	return NULL;
 }
 
-static struct ib_agent_port_private *
-ib_get_agent_port(const struct ib_device *device, int port_num)
+static struct ib_mad_agent *
+ib_get_agent_mad_agent(const struct ib_device *device, int port_num, int qpn)
 {
 	struct ib_agent_port_private *entry;
+	struct ib_mad_agent *agent = NULL;
 	unsigned long flags;
 
+	if (WARN_ON_ONCE((unsigned int)qpn >= ARRAY_SIZE(entry->agent)))
+		return NULL;
+
 	spin_lock_irqsave(&ib_agent_port_list_lock, flags);
 	entry = __ib_get_agent_port(device, port_num);
+	if (entry && entry->agent[qpn]) {
+		struct ib_mad_agent_private *mad_agent_priv =
+			container_of(entry->agent[qpn],
+				     struct ib_mad_agent_private, agent);
+
+		refcount_inc(&mad_agent_priv->refcount);
+		agent = entry->agent[qpn];
+	}
 	spin_unlock_irqrestore(&ib_agent_port_list_lock, flags);
-	return entry;
+	return agent;
 }
 
 void agent_send_response(const struct ib_mad_hdr *mad_hdr, const struct ib_grh *grh,
 			 const struct ib_wc *wc, const struct ib_device *device,
 			 int port_num, int qpn, size_t resp_mad_len, bool opa)
 {
-	struct ib_agent_port_private *port_priv;
+	struct ib_mad_agent_private *mad_agent_priv;
 	struct ib_mad_agent *agent;
 	struct ib_mad_send_buf *send_buf;
 	struct ib_ah *ah;
 	struct ib_mad_send_wr_private *mad_send_wr;
 
-	if (rdma_cap_ib_switch(device))
-		port_priv = ib_get_agent_port(device, 0);
-	else
-		port_priv = ib_get_agent_port(device, port_num);
-
-	if (!port_priv) {
+	agent = ib_get_agent_mad_agent(device,
+				       rdma_cap_ib_switch(device) ? 0 : port_num,
+				       qpn);
+	if (!agent) {
 		dev_err(&device->dev, "Unable to find port agent\n");
 		return;
 	}
 
-	agent = port_priv->agent[qpn];
+	mad_agent_priv = container_of(agent, struct ib_mad_agent_private, agent);
 	ah = ib_create_ah_from_wc(agent->qp->pd, wc, grh, port_num);
 	if (IS_ERR(ah)) {
 		dev_err(&device->dev, "ib_create_ah_from_wc error %pe\n", ah);
-		return;
+		goto out_deref;
 	}
 
 	if (opa && mad_hdr->base_version != OPA_MGMT_BASE_VERSION)
@@ -141,11 +151,13 @@ void agent_send_response(const struct ib_mad_hdr *mad_hdr, const struct ib_grh *
 		dev_err(&device->dev, "ib_post_send_mad error\n");
 		goto err2;
 	}
-	return;
+	goto out_deref;
 err2:
 	ib_free_send_mad(send_buf);
 err1:
 	rdma_destroy_ah(ah, RDMA_DESTROY_AH_SLEEPABLE);
+out_deref:
+	deref_mad_agent(mad_agent_priv);
 }
 
 static void agent_send_handler(struct ib_mad_agent *mad_agent,
diff --git a/drivers/infiniband/core/core_priv.h b/drivers/infiniband/core/core_priv.h
index aaf330b0d..db4e2c440 100644
--- a/drivers/infiniband/core/core_priv.h
+++ b/drivers/infiniband/core/core_priv.h
@@ -372,6 +372,7 @@ void rdma_umap_priv_init(struct rdma_umap_priv *priv,
 			 struct vm_area_struct *vma,
 			 struct rdma_user_mmap_entry *entry);
 
+void ib_disable_cq(struct ib_cq *cq);
 void ib_cq_pool_cleanup(struct ib_device *dev);
 
 bool rdma_nl_get_privileged_qkey(void);
diff --git a/drivers/infiniband/core/cq.c b/drivers/infiniband/core/cq.c
index 12304c9a9..62dbd0ce7 100644
--- a/drivers/infiniband/core/cq.c
+++ b/drivers/infiniband/core/cq.c
@@ -314,6 +314,35 @@ struct ib_cq *__ib_alloc_cq_any(struct ib_device *dev, void *private,
 }
 EXPORT_SYMBOL(__ib_alloc_cq_any);
 
+/**
+ * ib_disable_cq - disable and drain completion polling on a kernel CQ
+ * @cq: completion queue to disable
+ *
+ * Context: Process context (may sleep). Must not be called on a shared pool CQ.
+ */
+void ib_disable_cq(struct ib_cq *cq)
+{
+	if (WARN_ON_ONCE(cq->shared))
+		return;
+	if (cq->poll_disabled)
+		return;
+
+	cq->poll_disabled = true;
+	switch (cq->poll_ctx) {
+	case IB_POLL_DIRECT:
+		break;
+	case IB_POLL_SOFTIRQ:
+		irq_poll_disable(&cq->iop);
+		break;
+	case IB_POLL_WORKQUEUE:
+	case IB_POLL_UNBOUND_WORKQUEUE:
+		disable_work_sync(&cq->work);
+		break;
+	default:
+		WARN_ON_ONCE(1);
+	}
+}
+
 /**
  * ib_free_cq - free a completion queue
  * @cq:		completion queue to free.
@@ -333,19 +362,7 @@ void ib_free_cq(struct ib_cq *cq)
 		WARN_ONCE(ret, "Disable of kernel CQ shouldn't fail");
 	}
 
-	switch (cq->poll_ctx) {
-	case IB_POLL_DIRECT:
-		break;
-	case IB_POLL_SOFTIRQ:
-		irq_poll_disable(&cq->iop);
-		break;
-	case IB_POLL_WORKQUEUE:
-	case IB_POLL_UNBOUND_WORKQUEUE:
-		cancel_work_sync(&cq->work);
-		break;
-	default:
-		WARN_ON_ONCE(1);
-	}
+	ib_disable_cq(cq);
 
 	rdma_dim_destroy(cq);
 	trace_cq_free(cq);
diff --git a/drivers/infiniband/core/mad.c b/drivers/infiniband/core/mad.c
index 8124e0b5a..f5914d194 100644
--- a/drivers/infiniband/core/mad.c
+++ b/drivers/infiniband/core/mad.c
@@ -503,12 +503,6 @@ struct ib_mad_agent *ib_register_mad_agent(struct ib_device *device,
 }
 EXPORT_SYMBOL(ib_register_mad_agent);
 
-static inline void deref_mad_agent(struct ib_mad_agent_private *mad_agent_priv)
-{
-	if (refcount_dec_and_test(&mad_agent_priv->refcount))
-		complete(&mad_agent_priv->comp);
-}
-
 static void unregister_mad_agent(struct ib_mad_agent_private *mad_agent_priv)
 {
 	struct ib_mad_port_private *port_priv;
@@ -3306,6 +3300,7 @@ static int ib_mad_port_open(struct ib_device *device,
 	list_del_init(&port_priv->port_list);
 	spin_unlock_irqrestore(&ib_mad_port_list_lock, flags);
 
+	ib_disable_cq(port_priv->cq);
 	destroy_workqueue(port_priv->wq);
 error8:
 	destroy_mad_qp(&port_priv->qp_info[1]);
@@ -3343,6 +3338,7 @@ static int ib_mad_port_close(struct ib_device *device, u32 port_num)
 	list_del_init(&port_priv->port_list);
 	spin_unlock_irqrestore(&ib_mad_port_list_lock, flags);
 
+	ib_disable_cq(port_priv->cq);
 	destroy_workqueue(port_priv->wq);
 	destroy_mad_qp(&port_priv->qp_info[1]);
 	destroy_mad_qp(&port_priv->qp_info[0]);
diff --git a/drivers/infiniband/core/mad_priv.h b/drivers/infiniband/core/mad_priv.h
index f444357d3..cbee0380a 100644
--- a/drivers/infiniband/core/mad_priv.h
+++ b/drivers/infiniband/core/mad_priv.h
@@ -113,6 +113,12 @@ struct ib_mad_agent_private {
 	};
 };
 
+static inline void deref_mad_agent(struct ib_mad_agent_private *mad_agent_priv)
+{
+	if (refcount_dec_and_test(&mad_agent_priv->refcount))
+		complete(&mad_agent_priv->comp);
+}
+
 struct ib_mad_snoop_private {
 	struct ib_mad_agent agent;
 	struct ib_mad_qp_info *qp_info;
diff --git a/include/rdma/ib_verbs.h b/include/rdma/ib_verbs.h
index d6eaa3fee..ed312b357 100644
--- a/include/rdma/ib_verbs.h
+++ b/include/rdma/ib_verbs.h
@@ -1738,6 +1738,7 @@ struct ib_cq {
 	ktime_t timestamp;
 	u8 interrupt:1;
 	u8 shared:1;
+	bool poll_disabled;
 	unsigned int comp_vector;
 
 	/*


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
