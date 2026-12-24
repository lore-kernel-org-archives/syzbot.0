Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798110513;
	b=gRMTvLB9T/MNJKBhFIACTNC3H1KmFn/O31C1JX2dhuta2S2Ig+aOoP3BIndfjRXBeh/q
	 wtDKLdhPZch80FZoWEb4kgg8VTM9ll4nE5mXpZcucl6cC/ObxiIjhZIlRj1/s9GlTdEsT
	 otgf5a6pR2I5L6tZi04kbegKkjM9Zs0BAKSc+NExGaJMDoouSCFMfqsTun/t8Htr1Gsfl
	 qVeoNBsFkUZnen9bMXGGQtAxlnYB0cuCNOjENmAoLMO/3Uvns3etKbAWdr9hWi7Xsned6
	 vZdC/0cQIJOnCnIgYmGsqzvE7fWiKSG/FFYc+JKQNE82sb/3nMoeeYyG+mejF6CvLig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798110513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=u7rIQl5v/vipeFMd3JnvmX3godvh0aTbSkiTQi4D7z0=;
	b=2ymVStGJcDJH3VGo8qaXKKNEsITHldvZFZQAW10EBYOc1BEBZaUSKQnGOmyc0/Fkhduf
	 BjGls0ZUfLQodUf0Y6DVw2apQswxUrmlAmDa380/t4e9PaEobkHsZtK3YJubOSS0alvpN
	 weOUU9oXEfUQ4fldkaUYPfvnYlQdYf7YnJZSSuXQgGSP7Tx8flzYNiudPZefHAV0kSDCT
	 NbJU+iCTWLPYQvAzwTLI8WesKhtDuCY/roQsoEGlfUExCju91vESpdbHtbR25G//8fIln
	 AbS+0WAwXUgRsQ0sZTOgqL55wQyNZonInQIx3UdDoQYhQ8zye9LKfbDP5WG533DAriA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=j74+mbuo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5ADE606A31A
	for <syzbot@lists.linux.dev>; Thu, 24 Dec 2026 11:08:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5ADE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=j74+mbuo
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-8661bde0190so1849801a34.0
        for <syzbot@lists.linux.dev>; Thu, 24 Dec 2026 03:08:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798110511; cv=none;
        d=google.com; s=arc-20260327;
        b=sx1q+xCi0Rik5lcb6wMcptX2SgmszgZ8Xg1SJMe/Oq5BkiCP4c0qWfPE/j9+1mDWxD
         /QUqBT0vb/9uArwE0J/kwJxCglwFNRYzvkknJn4LfW+IIfmQpzfqtfqVrx/ijzgkdoyN
         d6Cv3lpAn5PbqNQtx78t2FQkDOLSmDNVaJMuvsjNJMGcTrFE8hVBcuc/00co4ZqP72w3
         YYqoEwvS9N0HQ66ktxIAeoggtDMKTclUnYv93ea2EW083PA+XGJxFgPkhyc0OhWFk/wY
         crR3We8q6j2O6prARO9az7f4S6U4MXEwpW0Su0m1fx6sW0eporq5C0IodIadtm8gYsXo
         7CAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=u7rIQl5v/vipeFMd3JnvmX3godvh0aTbSkiTQi4D7z0=;
        fh=e039vabjO60IwW4fGAsgu6TY/2GnQ1A/2nNDrCrYyos=;
        b=j1bOlW0mECXIQIl8A1lWR5Rnfqk7IVG7oYK8HVeZhNx8CdDRAnkHEDsl6AIacVokVZ
         BQ0bTGwGhE6dwRbtZTxk8pSjukeUEvhQAMcX/YUE/YApYtqdIJfphhO8I28wS5GVd15P
         6x15rdazqwpRvaQ9GtkRrDAZcipWowM8fu13B7GqqO7BYInodfzkhHkRcOHPrFVqJ4X6
         F1i41ZZxfh0HjMWt5+mypEdb9ufk7nX2HGCYDoNz5kCVEi4yg/jFraS4tanIpEZwLq8L
         6UeWdUJtvD5eUYVk8HvPSd4QaZWUdcTfBYVChiaY3b6uzmguMlEmJIzBTVWCrRmVRez1
         9NxA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798110511; x=1798715311; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=u7rIQl5v/vipeFMd3JnvmX3godvh0aTbSkiTQi4D7z0=;
        b=j74+mbuogfc9D4to2Z46INboqYoDtbxAI7yeQW0zKSQQbW3ZTp+8S4N/FtgYxPoJUu
         uh2JQhHtB2/gE16gn8fDC/VCl+F2RRZi3y2v5+pZbGOAMkKMySApWKJjwbhgaE8cSd/v
         GtGwTkLM4JsJrsq4zTi/JSvLk9SnDJgfaQ0VKq+f4/tujAlJU+n+fYb23q2P0iblb35D
         sF+fRq27+txXlTCgn4ccICeZjkxMGT5IgyB1zUxzbfRq+daXx20icxk9i5C2Ry/LRegV
         qN6OYijudL6bXGeOOkfXRUNF7pn0N/aQ8QZjsLrpJExHgu8esqDnWau+d9xXJTmbEY0q
         1Fag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798110511; x=1798715311;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u7rIQl5v/vipeFMd3JnvmX3godvh0aTbSkiTQi4D7z0=;
        b=B7fL6QXNMpOWAgWWECBMfktyMj/p9OWvXdct4D1d2py6xxRBs/2WqvKCDGYiPoeAj7
         DPLjlWRnH09WYwqOe2mJHR0UotoEghyQKuYkzPS4BxI7fN+qIemmJYU2a6Prhy1jsT9t
         0BD28jZPgIinWWQaSAdSQDLX5nCzlxPHogkco6EuxqnnI/0iYQn/3NwreIvUXvUx9iOL
         lgTMfaeyFNSSDh67k8eAcwdeAdQK93pbuBVVAqyry/F5MVMC7CdR7H2LxPwVkMMHvEB0
         jJ82Lery8qar7NpFbanB8ITGljYdOv21cAbSoyiAVvUtydxpx9h+mttWk//uqK9YcNaw
         f6Pg==
X-Forwarded-Encrypted: i=1; AL+hErHOxyGxb7En0Laqu7dyv0Eu/Ym7Dk0xbHCxnURhtbQRS+pXOQTtOSMCDOVrRtTcahDm8SUDodA=@lists.linux.dev
X-Gm-Message-State: AB4q+uF7Zd0rU2KyGUgdeYBDsVSeni7Cv1GEqYfZUqO3DbD9qofM56dh
	0u4Q+/jvSUXsZMbvuZzfKWQKU6cKSiOtwleIbcCqsg/MfN0yr5LjxF0wSkgMyOkg87PB2wzL8rx
	6yDYWpvXA9nMgwML472qzSgWgOIqm1Y7rxAT/iQBF
X-Gm-Gg: AZFdTZctJWIbeDfIO3dAW/jBbVY3pxqv1ZWcPMSP9tyMRZPjKYWi4fUgkpxsgAUMyu4
	3ds7YlRdXp1i+gPSR80wSqWhQyzf6reb2u5TQGyLdF1eLYj1Sn8IvN9CUcknH5AfpvYuWmETSFa
	62NHNicq4Pf49+HmdxcHTIxMFRO/muxpCRDOB/nkBNzmax4gfQSL7jJSB916XCFydJH7SJZ+tF1
	62V9LN2AIqZicHaKmoYLySgFctVmZ9nu0/Wy9PsSrjjAmepMpfOuX9fDVmApleeICPFFWtDkxBK
	xPDNe694ekItLeZ4A0nCOrbNQMAdZUjWp5jA9EaYC//7x+f0Mfpxtb9y6Nuf4FQRB8wWfifC1jD
	MZ38grM4m27+SLRGyGUHmZfdaa3yE7E9gLb7AJxpe0/wLZOIbrKHWO4xS1Jjm/sCb5QTUBHlZD6
	epCW4qAvRTedwk2LUkl5w1uejfd3IEHtYcDPY5eOx8MA7rPPFPOi3umcWqv1g5QZPUFkzVZ856B
	9YlPSqc+ay4hNsV2j7O0ghPC9fKJWB5
X-Received: by 2002:a05:6830:4111:b0:866:5763:a0b3 with SMTP id
 46e09a7af769-86683fe25a1mr7057291a34.5.1798110511063; Thu, 24 Dec 2026
 03:08:31 -0800 (PST)
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <5c5b7187-40aa-4d50-9a30-be703d0af5a6@mail.kernel.org>
In-Reply-To: <5c5b7187-40aa-4d50-9a30-be703d0af5a6@mail.kernel.org>
From: Aleksandr Nogikh <nogikh@google.com>
Date: Thu, 24 Dec 2026 12:08:19 +0100
X-Gm-Features: Aa3M54rdqOCgwuR-1__4uLn5lwy4Jta6nlrnI83hkzsXBsvz8Mxyzm0kuJxTDPk
Message-ID: <CANp29Y6MF-ofa8TSE4yY18tvZS9DcLyGJ_9heN7ASepSJoZxwg@mail.gmail.com>
Subject: Re: [PATCH RFC] RDMA/mad: Disable CQ polling before destroying MAD QPs
To: syzbot <syzbot@kernel.org>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

#syz reject

Too big

On Wed, Dec 23, 2026 at 5:57=E2=80=AFPM 'syzbot' via
syzkaller-upstream-moderation
<syzkaller-upstream-moderation@googlegroups.com> wrote:
>
> MAD port teardown in ib_mad_port_close() removes port_priv from port_list=
,
> destroys port_priv->wq, and frees the SMI/GSI QPs with destroy_mad_qp()
> before calling ib_free_cq(). Since commit d53e11fdf053 ("IB/mad: use CQ
> abstraction"), MAD CQ completions run on the CQ's own workqueue context
> (currently IB_POLL_UNBOUND_WORKQUEUE) rather than port_priv->wq, so
> destroy_workqueue(port_priv->wq) no longer waits for in-flight completion
> callbacks, and ib_free_cq() only cancels cq->work after the QPs are alrea=
dy
> freed. Both ib_mad_recv_done() and ib_mad_send_done() check
> list_empty_careful(&port_priv->port_list) only once on entry and can
> subsequently sleep, for example in agent_send_response() via
> ib_create_ah_from_wc(). If teardown frees qp_info->qp in the meantime,
> reposting a receive buffer in ib_mad_post_receive_mads() dereferences
> qp->device on the freed struct ib_qp in ib_post_recv(), triggering a KASA=
N
> slab-use-after-free read of size 8. The error9 unwind path in
> ib_mad_port_open() has the same teardown ordering bug.
>
> Add an RDMA-core-internal ib_disable_cq() helper backed by a new bool
> poll_disabled field in struct ib_cq so kernel CQ polling can be disabled
> and drained idempotently before destroying QPs, and call it from
> ib_free_cq() instead of open-coding the per-poll_ctx teardown. For
> IB_POLL_WORKQUEUE and IB_POLL_UNBOUND_WORKQUEUE, ib_disable_cq() uses
> disable_work_sync(&cq->work) so completion work cannot be re-armed while
> QPs are being destroyed. It also warns and returns on shared pool CQs. Ca=
ll
> ib_disable_cq(port_priv->cq) immediately after removing
> port_priv->port_list and before destroy_workqueue(port_priv->wq) and
> destroy_mad_qp() in both ib_mad_port_close() and the error9 path of
> ib_mad_port_open(). Simply moving ib_free_cq() before destroy_mad_qp() is
> not possible because ib_free_cq() requires cq->usecnt to be zero.
>
> Because CQ completions no longer run on port_priv->wq,
> unregister_mad_agent()'s flush_workqueue(port_priv->wq) also no longer
> synchronizes with an in-flight agent_send_response() sleeping in
> ib_create_ah_from_wc() after ib_agent_port_close() unregisters the agent.
> Move deref_mad_agent() to mad_priv.h, replace ib_get_agent_port() with
> ib_get_agent_mad_agent() to bounds-check qpn and take a reference on
> mad_agent_priv->refcount under ib_agent_port_list_lock, and drop that
> reference on all exit paths of agent_send_response(). Keeping port_priv->=
cq
> enabled until ib_mad_port_close() runs after ib_agent_port_close() also
> ensures unregister_mad_agent() does not deadlock waiting for in-flight se=
nd
> completions.
>
> Fixes: d53e11fdf053 ("IB/mad: use CQ abstraction")
>
> Fixes: d53e11fdf053 ("IB/mad: use CQ abstraction")
> Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon Gemini:gemini-3.=
8-flash syzbot
> Reported-by: syzbot+c2c7d938b731e6326713@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3Dc2c7d938b731e6326713
> Link: https://syzkaller.appspot.com/ai_job?id=3D657ac21f-421f-4206-b145-0=
f45aa02f811
> To: "Jason Gunthorpe" <jgg@ziepe.ca>
> To: "Leon Romanovsky" <leon@kernel.org>
> To: <linux-rdma@vger.kernel.org>
> To: "Christoph Hellwig" <hch@infradead.org>
> Cc: "Edward Srouji" <edwards@nvidia.com>
> Cc: "Erni Sri Satya Vennela" <ernis@linux.microsoft.com>
> Cc: "Jiri Pirko" <jiri@resnulli.us>
> Cc: "Li RongQing" <lirongqing@baidu.com>
> Cc: "Stefan Metzmacher" <metze@samba.org>
> Cc: "Michael Bommarito" <michael.bommarito@gmail.com>
> Cc: "Michael Guralnik" <michaelgur@nvidia.com>
> Cc: "Patrisious Haddad" <phaddad@nvidia.com>
> Cc: "Jiale Yao" <yaojiale02@163.com>
>
> ---
> diff --git a/drivers/infiniband/core/agent.c b/drivers/infiniband/core/ag=
ent.c
> index 7847ede21..8d60e1ac4 100644
> --- a/drivers/infiniband/core/agent.c
> +++ b/drivers/infiniband/core/agent.c
> @@ -75,43 +75,53 @@ __ib_get_agent_port(const struct ib_device *device, i=
nt port_num)
>         return NULL;
>  }
>
> -static struct ib_agent_port_private *
> -ib_get_agent_port(const struct ib_device *device, int port_num)
> +static struct ib_mad_agent *
> +ib_get_agent_mad_agent(const struct ib_device *device, int port_num, int=
 qpn)
>  {
>         struct ib_agent_port_private *entry;
> +       struct ib_mad_agent *agent =3D NULL;
>         unsigned long flags;
>
> +       if (WARN_ON_ONCE((unsigned int)qpn >=3D ARRAY_SIZE(entry->agent))=
)
> +               return NULL;
> +
>         spin_lock_irqsave(&ib_agent_port_list_lock, flags);
>         entry =3D __ib_get_agent_port(device, port_num);
> +       if (entry && entry->agent[qpn]) {
> +               struct ib_mad_agent_private *mad_agent_priv =3D
> +                       container_of(entry->agent[qpn],
> +                                    struct ib_mad_agent_private, agent);
> +
> +               refcount_inc(&mad_agent_priv->refcount);
> +               agent =3D entry->agent[qpn];
> +       }
>         spin_unlock_irqrestore(&ib_agent_port_list_lock, flags);
> -       return entry;
> +       return agent;
>  }
>
>  void agent_send_response(const struct ib_mad_hdr *mad_hdr, const struct =
ib_grh *grh,
>                          const struct ib_wc *wc, const struct ib_device *=
device,
>                          int port_num, int qpn, size_t resp_mad_len, bool=
 opa)
>  {
> -       struct ib_agent_port_private *port_priv;
> +       struct ib_mad_agent_private *mad_agent_priv;
>         struct ib_mad_agent *agent;
>         struct ib_mad_send_buf *send_buf;
>         struct ib_ah *ah;
>         struct ib_mad_send_wr_private *mad_send_wr;
>
> -       if (rdma_cap_ib_switch(device))
> -               port_priv =3D ib_get_agent_port(device, 0);
> -       else
> -               port_priv =3D ib_get_agent_port(device, port_num);
> -
> -       if (!port_priv) {
> +       agent =3D ib_get_agent_mad_agent(device,
> +                                      rdma_cap_ib_switch(device) ? 0 : p=
ort_num,
> +                                      qpn);
> +       if (!agent) {
>                 dev_err(&device->dev, "Unable to find port agent\n");
>                 return;
>         }
>
> -       agent =3D port_priv->agent[qpn];
> +       mad_agent_priv =3D container_of(agent, struct ib_mad_agent_privat=
e, agent);
>         ah =3D ib_create_ah_from_wc(agent->qp->pd, wc, grh, port_num);
>         if (IS_ERR(ah)) {
>                 dev_err(&device->dev, "ib_create_ah_from_wc error %pe\n",=
 ah);
> -               return;
> +               goto out_deref;
>         }
>
>         if (opa && mad_hdr->base_version !=3D OPA_MGMT_BASE_VERSION)
> @@ -141,11 +151,13 @@ void agent_send_response(const struct ib_mad_hdr *m=
ad_hdr, const struct ib_grh *
>                 dev_err(&device->dev, "ib_post_send_mad error\n");
>                 goto err2;
>         }
> -       return;
> +       goto out_deref;
>  err2:
>         ib_free_send_mad(send_buf);
>  err1:
>         rdma_destroy_ah(ah, RDMA_DESTROY_AH_SLEEPABLE);
> +out_deref:
> +       deref_mad_agent(mad_agent_priv);
>  }
>
>  static void agent_send_handler(struct ib_mad_agent *mad_agent,
> diff --git a/drivers/infiniband/core/core_priv.h b/drivers/infiniband/cor=
e/core_priv.h
> index aaf330b0d..db4e2c440 100644
> --- a/drivers/infiniband/core/core_priv.h
> +++ b/drivers/infiniband/core/core_priv.h
> @@ -372,6 +372,7 @@ void rdma_umap_priv_init(struct rdma_umap_priv *priv,
>                          struct vm_area_struct *vma,
>                          struct rdma_user_mmap_entry *entry);
>
> +void ib_disable_cq(struct ib_cq *cq);
>  void ib_cq_pool_cleanup(struct ib_device *dev);
>
>  bool rdma_nl_get_privileged_qkey(void);
> diff --git a/drivers/infiniband/core/cq.c b/drivers/infiniband/core/cq.c
> index 12304c9a9..62dbd0ce7 100644
> --- a/drivers/infiniband/core/cq.c
> +++ b/drivers/infiniband/core/cq.c
> @@ -314,6 +314,35 @@ struct ib_cq *__ib_alloc_cq_any(struct ib_device *de=
v, void *private,
>  }
>  EXPORT_SYMBOL(__ib_alloc_cq_any);
>
> +/**
> + * ib_disable_cq - disable and drain completion polling on a kernel CQ
> + * @cq: completion queue to disable
> + *
> + * Context: Process context (may sleep). Must not be called on a shared =
pool CQ.
> + */
> +void ib_disable_cq(struct ib_cq *cq)
> +{
> +       if (WARN_ON_ONCE(cq->shared))
> +               return;
> +       if (cq->poll_disabled)
> +               return;
> +
> +       cq->poll_disabled =3D true;
> +       switch (cq->poll_ctx) {
> +       case IB_POLL_DIRECT:
> +               break;
> +       case IB_POLL_SOFTIRQ:
> +               irq_poll_disable(&cq->iop);
> +               break;
> +       case IB_POLL_WORKQUEUE:
> +       case IB_POLL_UNBOUND_WORKQUEUE:
> +               disable_work_sync(&cq->work);
> +               break;
> +       default:
> +               WARN_ON_ONCE(1);
> +       }
> +}
> +
>  /**
>   * ib_free_cq - free a completion queue
>   * @cq:                completion queue to free.
> @@ -333,19 +362,7 @@ void ib_free_cq(struct ib_cq *cq)
>                 WARN_ONCE(ret, "Disable of kernel CQ shouldn't fail");
>         }
>
> -       switch (cq->poll_ctx) {
> -       case IB_POLL_DIRECT:
> -               break;
> -       case IB_POLL_SOFTIRQ:
> -               irq_poll_disable(&cq->iop);
> -               break;
> -       case IB_POLL_WORKQUEUE:
> -       case IB_POLL_UNBOUND_WORKQUEUE:
> -               cancel_work_sync(&cq->work);
> -               break;
> -       default:
> -               WARN_ON_ONCE(1);
> -       }
> +       ib_disable_cq(cq);
>
>         rdma_dim_destroy(cq);
>         trace_cq_free(cq);
> diff --git a/drivers/infiniband/core/mad.c b/drivers/infiniband/core/mad.=
c
> index 8124e0b5a..f5914d194 100644
> --- a/drivers/infiniband/core/mad.c
> +++ b/drivers/infiniband/core/mad.c
> @@ -503,12 +503,6 @@ struct ib_mad_agent *ib_register_mad_agent(struct ib=
_device *device,
>  }
>  EXPORT_SYMBOL(ib_register_mad_agent);
>
> -static inline void deref_mad_agent(struct ib_mad_agent_private *mad_agen=
t_priv)
> -{
> -       if (refcount_dec_and_test(&mad_agent_priv->refcount))
> -               complete(&mad_agent_priv->comp);
> -}
> -
>  static void unregister_mad_agent(struct ib_mad_agent_private *mad_agent_=
priv)
>  {
>         struct ib_mad_port_private *port_priv;
> @@ -3306,6 +3300,7 @@ static int ib_mad_port_open(struct ib_device *devic=
e,
>         list_del_init(&port_priv->port_list);
>         spin_unlock_irqrestore(&ib_mad_port_list_lock, flags);
>
> +       ib_disable_cq(port_priv->cq);
>         destroy_workqueue(port_priv->wq);
>  error8:
>         destroy_mad_qp(&port_priv->qp_info[1]);
> @@ -3343,6 +3338,7 @@ static int ib_mad_port_close(struct ib_device *devi=
ce, u32 port_num)
>         list_del_init(&port_priv->port_list);
>         spin_unlock_irqrestore(&ib_mad_port_list_lock, flags);
>
> +       ib_disable_cq(port_priv->cq);
>         destroy_workqueue(port_priv->wq);
>         destroy_mad_qp(&port_priv->qp_info[1]);
>         destroy_mad_qp(&port_priv->qp_info[0]);
> diff --git a/drivers/infiniband/core/mad_priv.h b/drivers/infiniband/core=
/mad_priv.h
> index f444357d3..cbee0380a 100644
> --- a/drivers/infiniband/core/mad_priv.h
> +++ b/drivers/infiniband/core/mad_priv.h
> @@ -113,6 +113,12 @@ struct ib_mad_agent_private {
>         };
>  };
>
> +static inline void deref_mad_agent(struct ib_mad_agent_private *mad_agen=
t_priv)
> +{
> +       if (refcount_dec_and_test(&mad_agent_priv->refcount))
> +               complete(&mad_agent_priv->comp);
> +}
> +
>  struct ib_mad_snoop_private {
>         struct ib_mad_agent agent;
>         struct ib_mad_qp_info *qp_info;
> diff --git a/include/rdma/ib_verbs.h b/include/rdma/ib_verbs.h
> index d6eaa3fee..ed312b357 100644
> --- a/include/rdma/ib_verbs.h
> +++ b/include/rdma/ib_verbs.h
> @@ -1738,6 +1738,7 @@ struct ib_cq {
>         ktime_t timestamp;
>         u8 interrupt:1;
>         u8 shared:1;
> +       bool poll_disabled;
>         unsigned int comp_vector;
>
>         /*
>
>
> base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
> --
> This is an AI-generated patch subject to moderation.
> Reply with '#syz upstream' to Sign-off the patch as a human author
> and send it to the upstream kernel mailing lists.
> Reply with '#syz reject' to reject it ('#syz unreject' to undo).
> Reply with '#syz hold' to stop reporting the bug further ('#syz unhold' t=
o undo).
>
> See https://goo.gle/syzbot-ai-patches for information about AI-generated =
patches.
> You can comment on the patch as usual, syzbot will try to address
> the comments and send a new version of the patch if necessary.
> syzbot engineers can be reached at syzkaller@googlegroups.com.
>
> --
> You received this message because you are subscribed to the Google Groups=
 "syzkaller-upstream-moderation" group.
> To unsubscribe from this group and stop receiving emails from it, send an=
 email to syzkaller-upstream-moderation+unsubscribe@googlegroups.com.
> To view this discussion visit https://groups.google.com/d/msgid/syzkaller=
-upstream-moderation/5c5b7187-40aa-4d50-9a30-be703d0af5a6%40mail.kernel.org=
.
