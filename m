Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798209609;
	b=FvR20Mc0A+YKVf2L31tZJDdaiG9p107wQDBZQUDb/U5Iprsgr9oWPXCjBuLGABBktz4S
	 mz/za8bP3GgWwBq98zUyih1F+oPVKaugjLa1EDzWFTxFC1KW6UUu43XL3zWg0Ga949i5L
	 Ly4IAmDL/ywh4uDzrPkaDCoV/m93bBHRLEtxAmC5Sxee1awnw2qQDQ4Gsb9KTDWgSWuTp
	 f9qbl7fgA106rp1vReSNO48WJWWT3I9tnkeeAqiQkRs/d1mYiAbeyK8d5QliktM14lYz8
	 5l0Hf8adNtnT85atE0lVodP/rFmBYHH1qnh1RfbLH84WNhmPH8Rz+OCLXKnLpOMAQYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798209609;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=LvQsNx5PjaH9ugHzFQ4ld7ppE2fQnKLXotDVWsNX0uI=;
	b=3MGYj0KEufaYPl5qCa3WCwbRrcUU1S/PrYzAlZAaQEB/heTSGEEAmuKo7HGO+BioevxN
	 DR3wwEqILZDWR8Uay0Wkj9cqF0xbvFESTVTl9chWdrE+9J7HI3ZWB1mfS2zHNs4UgRLcM
	 gWK+AQI6BQmkJhOX9zvCrS+Zo1loZYHhfoGbPlF0to1drBTUfi4y0iCVYSBusdJWhJGWO
	 bzOk9lKha6aSD8mshLQWPslruiN00nx5XIyNVSDTEo2NpO+rcWecpLLfpjiMowtNzmTbg
	 Nkee4nmHKOqZU7HlFf/JonzhSYwcAyJzaEKSOws6co1IdWjTLlnr+X1gCRUJGfX7jkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G2y7UA18;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5AED606A31A
	for <syzbot@lists.linux.dev>; Fri, 25 Dec 2026 14:40:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5AED606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G2y7UA18
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c566b9e2899so571328466b.0
        for <syzbot@lists.linux.dev>; Fri, 25 Dec 2026 06:40:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798209607; x=1798814407; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LvQsNx5PjaH9ugHzFQ4ld7ppE2fQnKLXotDVWsNX0uI=;
        b=G2y7UA18qCuhO58rq7WZgCH0d2v8xw2tLDRPR3vl7oRHl/dyLJzdWYd7oRRPygwUcB
         2Sbyx0GJ8sQzuegL9wVB3chJfDnLC1BUF/f3dPgAZ3/UrC+4b8sHmZrxZpOVj9HFbCEn
         w17JRMNmG2VDS1bYRGHaFGmpFyA5fmGwdZmWmNHhtQEDJ4DOwbQ13ti2CPJPmksDh/Zz
         Y/ht0x9cQzQ0GlNOEE0et57PVJ2QYVnmpbW0qy3YWcfVn0zkVNBkylmI+7cKbnJ5PeTs
         9p4kDIGpYGAlRSPHFFPdeGV5YLbUI/ZdIOR81XpUsBesvyOsd3lWvhzj1NpKxugUJb7k
         NvHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798209607; x=1798814407;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LvQsNx5PjaH9ugHzFQ4ld7ppE2fQnKLXotDVWsNX0uI=;
        b=Vd84fHQlICE3bEDdmLQvWC49juIp7Ssc75foRl2yCNvpIYvTM87nqpOdateJdUmxAu
         5QYPCZCiVPQQhkaKjuNGWHXMNBtaCCnL+l+jrtB7YyWLPF5SkxgOeX6Mm1HOi3eg77Co
         AU8I94Z3rDmTtENSOWg/GItk1VaFO54IYRl3EYeCdSAhlI1OhKsmjTkXVDwdfNB1ObCF
         yNgsWvoplDqujn7fNXPJXfGig3evufGAu/+gzFOuPN6mvk80tveMl2A+DkQa3y0ajPQS
         e9U2E8G9b+dsdQWWv36ewhcmtWS10+s1J2p7wHLI+zhGIa/WN0eWpescSyKrf6oHxmT/
         +Elw==
X-Forwarded-Encrypted: i=1; AL+hErHz/BcsJXOMSylYN+g5vOLOEJJ2wqSWnb1nyudQIVfbqVfz9ZQG3wk4ipkraRVxFdKHALVcmQk=@lists.linux.dev
X-Gm-Message-State: AB4q+uFvcRvFyO6vM/EzFFV/m15MKX7NQuhbDfdnwY+4RzFFX5lGQFBe
	NKxgWD6uKia/JLpPfkNv3YRHzm2DxBQwusjaTBjlH+lKjlTjMicRT6l0
X-Gm-Gg: AZFdTZfCqoLCwwIynMTwD0qDqq9dIFazIlnlWdsnclp0Mj3nEvIFTMS8tFOWGr1oFgX
	vc3nAKzLyjdhhE6EsvtGVsphFvKqHlvSoknp6XnUwQwUD2Bvl7YIYFGgmtEYgV5tEVZVWU7eT/0
	bJi6/A4LUr2uiSrpg5Ea30xQa/u2Sq/dBgAWI8ITj4j8oDEaff2iP7Y3KigVGc5484npUg6Bc/9
	sAJRedBJWgP/o9M+kvfXkVJr7kEx5wWI/gr1mGt+ZAWAx6bjI0z80mCHNArJA2uc05SDOS93EDk
	Zv41DWpsThy4d/4jd+bAv0nsW74a1NuKOxlHp4C9j1NC5FmA+odl2W569UdCyrNY83eIqnuqKTV
	Jte71bL/at+JpviXibDZmfphuYXMcq8WBzfnDZ/8HHgwOrOySnUWJk543mtZt0l0nJdn0R9rTby
	93/f56AXJpjbAJiMMJFWhMpnjtzrRW/jSs/+M/m/kFOnfl7/cXOh1k0/bhSAU3j59+dFq7NI2N6
	IiFFRaz8sdUlSKWTZPMqrjKqo7JsleF506PgPY9Em6xIjH4Nvztl9TF9Su+PieP8wL3hBGnHh3J
	KRIV43+GNns1GnKOwkvWaooVtk+9AzybnpPmBX3az8ffcdULBYlQ9Lj2Ojd4NV4AZDIYRDkDVdS
	ySK8=
X-Received: by 2002:a17:907:8690:b0:c3f:84aa:af0d with SMTP id a640c23a62f3a-c59ea818b89mr807422366b.18.1798209606976;
        Fri, 25 Dec 2026 06:40:06 -0800 (PST)
Received: from localhost ([188.146.172.28])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f57c5sm520631766b.47.2026.12.25.06.40.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 06:40:06 -0800 (PST)
Date: Fri, 25 Dec 2026 15:40:05 +0100
From: Bart Chronowski <immersa.bartosz.chronowski@gmail.com>
To: syzbot <syzbot@kernel.org>
Cc: syzkaller-upstream-moderation@googlegroups.com, nogikh@google.com, 
	syzbot@lists.linux.dev
Subject: Re: [PATCH RFC v2] dm: reject empty request-based tables on
 bio-based devices
Message-ID: <4p42n4awoxrduiihgzp7yctn5cadyfsqfpjt2kwjh7sfkwtt4a@xr3iut66t5nk>
References: <4408819f-d75e-44ca-bae5-8e5b4687d032@mail.kernel.org>
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4408819f-d75e-44ca-bae5-8e5b4687d032@mail.kernel.org>

Required changes:
- Commit message: Keep the existing cause and fix explanation. Add a short
  history using very simple words and short sentences. Explain these facts:
  request-only inheritance already existed; 6936c12cf809 moved it to also
  copy all_blk_mq, but allowed copying a bio-based live type; later removal
  of legacy request I/O and all_blk_mq left only one request-based type, so
  compatible empty request tables no longer need to copy the live type.
  Explain why keeping the selected type rejects incompatible bio devices
  while preserving valid empty request tables and the empty-device return.
  Do not describe 6936c12cf809 as introducing inheritance from scratch.

  After describing those table-load outcomes, add "This has been confirmed in validation testing."
  Keep that claim limited to the three table-load cases described below.

--
Why this is needed, details:

Request-based DM used to support both legacy queues and blk-mq queues.
An empty replacement table has no backing devices to determine the mode,
so it inherited the live mapping's request subtype. That handling already
existed before 6936c12cf809 and was restricted to a request-based live device.

Commit 6936c12cf809 moved that handling into verify_rq_based() so an empty
replacement could also keep all_blk_mq, which recorded whether all backing
devices used blk-mq. That solved a real problem. But the moved code copied
the type whenever a live table existed, even if it was bio-based. A request
multipath target could then be labelled bio-based without changing its
request-mode private state. This hid the mismatch from table_load().

Commit 6a23e05c2fe3 removed the legacy request I/O path and all_blk_mq.
Commit 953923c09fe8 renamed the remaining mode to DM_TYPE_REQUEST_BASED.
A new request table now already has the right type for a live request
device. Copying that same type adds nothing; copying a bio type is wrong.
Keeping the selected request type lets is_valid_type() reject the mismatch.

The v2 patch keeps the empty-device early return and removes only the live
table lookup and type copy from verify_rq_based(). It does not remove empty
table support. Hybrid error tables still select the device's type earlier,
and the separate bio/DAX path is unchanged. No code change is requested.

Validation testing passed for:
- live bio plus empty request multipath: rejected with EINVAL;
- live bio plus explicit queue_mode bio: accepted;
- live request plus empty request multipath: accepted, including replacement.

Kind Regards,
BART CHRONOWSKI

On Tue, Dec 22, 2026 at 08:03:22PM +0000, syzbot wrote:
> In dm_table_determine_type(), the request-based verification path
> overwrites t->type with the live table's type when the new table's device
> list is empty. If a bio-based mapped_device is active and userspace loads
> an empty request-based table such as a multipath target with zero priority
> groups, the target retains its request-mode private state while t->type is
> overwritten from DM_TYPE_REQUEST_BASED to DM_TYPE_BIO_BASED (or
> DM_TYPE_DAX_BIO_BASED). This hides the type mismatch from the
> is_valid_type() check in table_load() and binds a request-based target onto
> a bio-based device whose md->queue->requeue_work was never initialized.
> Subsequent suspend calls multipath_presuspend(), which reaches
> dm_mq_kick_requeue_list() on the uninitialized requeue_work, triggering
> debugobjects and workqueue warnings ("ODEBUG: assert_init not available"
> and warnings in __queue_delayed_work() and __queue_work()).
> 
> Remove the live_table type inheritance from the request-based path in
> dm_table_determine_type() while keeping the early return when the device
> list is empty. Since DM_TYPE_REQUEST_BASED is the only request-based mode,
> preserving t->type ensures table_load() rejects incompatible bio-based
> devices while still allowing valid empty request-based tables.
> 
> This patch and commit description were prepared with automated assistance.
> 
> Fixes: 6936c12cf809 ("dm table: fix 'all_blk_mq' inconsistency when an empty table is loaded")
> Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
> Reported-by: syzbot+f6d204856e6c74e2d2e6@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=f6d204856e6c74e2d2e6
> Link: https://syzkaller.appspot.com/ai_job?id=c0f134f3-ddd1-4b0a-86af-3e6d6aaa2d9e
> To: "Alasdair Kergon" <agk@redhat.com>
> To: "Benjamin Marzinski" <bmarzins@redhat.com>
> To: <dm-devel@lists.linux.dev>
> To: "Mikulas Patocka" <mpatocka@redhat.com>
> To: "Mike Snitzer" <snitzer@kernel.org>
> Cc: <stable@vger.kernel.org>
> 
> ---
> v2:
> - Removed the drivers/md/dm-mpath.c nopath_timer change and kept only the
> drivers/md/dm-table.c fix
> - Updated the commit description to remove the nopath_timer rationale and
> focus on the empty request-based table admission defect
> - Expressed generated-content disclosure as ordinary prose instead of using
> an Assisted-by trailer
> 
> v1:
> https://lore.kernel.org/all/68b311bf-3ee8-468c-948b-8afecfe64768@mail.kernel.org/T/
> ---
> diff --git a/drivers/md/dm-table.c b/drivers/md/dm-table.c
> index 48f25ab6b..a95a0ecc0 100644
> --- a/drivers/md/dm-table.c
> +++ b/drivers/md/dm-table.c
> @@ -983,16 +983,8 @@ static int dm_table_determine_type(struct dm_table *t)
>  		return -EINVAL;
>  	}
>  
> -	if (list_empty(devices)) {
> -		int srcu_idx;
> -		struct dm_table *live_table = dm_get_live_table(t->md, &srcu_idx);
> -
> -		/* inherit live table's type */
> -		if (live_table)
> -			t->type = live_table->type;
> -		dm_put_live_table(t->md, srcu_idx);
> +	if (list_empty(devices))
>  		return 0;
> -	}
>  
>  	ti = dm_table_get_immutable_target(t);
>  	if (!ti) {
> 
> 
> base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
> -- 
> This is an AI-generated patch subject to moderation.
> Reply with '#syz upstream' to Sign-off the patch as a human author
> and send it to the upstream kernel mailing lists.
> Reply with '#syz reject' to reject it ('#syz unreject' to undo).
> Reply with '#syz hold' to stop reporting the bug further ('#syz unhold' to undo).
> 
> See https://goo.gle/syzbot-ai-patches for information about AI-generated patches.
> You can comment on the patch as usual, syzbot will try to address
> the comments and send a new version of the patch if necessary.
> syzbot engineers can be reached at syzkaller@googlegroups.com.
