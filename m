Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798553922;
	b=vnddySqw6IbaC2Deeq84m0rQbHjoHj/eo0wzn10us2WHNlwAf/0AsW+WgyTJiUP52t57
	 cvYaR7nPwqfufKfyYG9rabFg1MXjzCtgcm2Qr0pDaDSJWlhjdLFOd+D8v5kkemV3829La
	 u/6ERp25t0dAW1/rw63pFVGflWoi2VIeiRooiMt/nNAJjSX2ZHYNKX3XKF6fwAwjb66Xb
	 dsjsiFV8o6j4arIM34LCfrUwOfrKEjpnhGFKsESvCMns2nLe2I0oPPxfRWNTD2wHa4zMa
	 zMDKgn8qHkrJ/bWLA44YrhtPZCT5U4wuobY5LSkWJi/84buoK1NNmC5CMGS54GKsGgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798553922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=YMR0ijQFYAQqVY6YV/MRxSrf2Ksx4umMvVW0X9WFYOg=;
	b=Jra1miw9eGirutkiWYJyIkX65kRCbdAT3D+acGzq3+mC5eZMKGhUu4F3UKQtspvsNubn
	 elSZjs9j3ZKhwAARNgwzohozJfMuY43G7RrQNdC0BWQaVzjWuEHypkUQSsU8kCZztE8fU
	 Y++32QGKW2fJI5jURvOUI1LM7Ul9umTiVKAGYIDG2Tz/xiXFmcko4JMCa0ILBcKVk4oW/
	 3A5DkMdcmy7XjuLdRU1vcG8I5Z2y2Vu9bgIFFPqVEH1nTXvl+qnPsK6mBhSrKXE6NRamH
	 nv20tuvos6Nydt0YNSvSvm1EAVeqIyOUPcpKAMXsYXzVLZ2fDVdvjr8pUF3kaGBslGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n+HYdPif;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BC56606A31F
	for <syzbot@lists.linux.dev>; Tue, 29 Dec 2026 14:18:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BC56606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n+HYdPif
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c59a1620ef2so1025428666b.1
        for <syzbot@lists.linux.dev>; Tue, 29 Dec 2026 06:18:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798553920; x=1799158720; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YMR0ijQFYAQqVY6YV/MRxSrf2Ksx4umMvVW0X9WFYOg=;
        b=n+HYdPifui2+RITU+lZ46C8gUA7uPEl4kFe52mTIlvCS6tUx/JMRiK4V1chPsPJxQD
         gSPccFmR4jfCAkKCZtnZHvCNmn3fKQC6xc8xz1/iUvhGjjIhUpKHb/GivWM592zUVhgM
         LrRWO6ocbILIyCr7NmCIu4lGIshSmKY0ytAGqhJdqC6stm2RoqwpRXj3LM88ygx6Lw11
         mwEgu9l39Zo8xxF7JT9HX5vwAnUgL7XKfxWXYGa44eHoqM7i/u4bPD0gr17K4kwr9GZJ
         /ZRwo2fQi1IwyKGMA20I+GCbDG4ZcLHpYJZJVSco+iNZdA2fjE4cAi+Zh2DQsD8s9IlF
         pauA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798553920; x=1799158720;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YMR0ijQFYAQqVY6YV/MRxSrf2Ksx4umMvVW0X9WFYOg=;
        b=Gl4JJO20UaMJ+8ojo+LMT4efIv/I9nkuJAV3SyBm6HzhMTD39F1aoMSe1l+IHebjuk
         rP3KRsm9AqJQDuX0oR8SLp9RbotFfehf5mTT3aonFOxOk7JtrEHUKZ10dHwM1nTjYO3Z
         jpiLI6wu8wAKUP0sy+2vMtmVPTLIEFx33WnqVKrxOKekrxOtxfluG8mESvE6/iRLwBof
         tZ40oZ8UH8OgyoEB5qmsFeQ+VYWIuVRKw5S0/wZHWPwoS9V4PNqpqQUp4hLvQHE4ShCW
         HsFf8aFNhHtafgrrVG7vYr4K0+0ikh+wWN0SQdfokUsfJ0+9l3oquzuyaR/HseoOAVHn
         SS4w==
X-Forwarded-Encrypted: i=1; AL+hErHeHc4kj7pBamb2DOmgvMOCtRfLh7orhUPVrOtmqjL1H9BZHEW9u2TUYeX2Zxrakz8XEGPlR1I=@lists.linux.dev
X-Gm-Message-State: AB4q+uFsewZEwaIB6R/9lK9DCE2e5YNpdXIqchJmh/NDRlnpDYL95UvO
	XfBy8zAHgXuWRdKDkUjX7AWklX3duiAzLiE5z7MaNguGZb5SmbXtbAy5
X-Gm-Gg: AZFdTZcOK0V6IGJLHmpwEyJm21me7k50T5xMu2xEwLpHEsOgUzB6AUtLPziYiIjW9JZ
	M12rsQbbs6uxI3ZXgaoiX3WD7LPzFAnx9z9zF+M8d/Q049d/+jN+xe9J27EpEWjr4zTuZCFyuO+
	TfINcq46239jPbmHynog8OWSrIOr/IhCv1OJApSsZVcPV0iHvjyAwGsyx9+AzftEvGpcTI03PcJ
	a8VPJAa4XUMQCzYEBkOr/niOEknfY1xlRrjGpe+JSs6R+ZMBgMP+z10YrfdX/WVyftj/LLPrQSN
	qUt3eY0fHW4yrrrQh/H/72dQCGRky4gB6LThtF9viDkKeEdxmYPn1R+IpUdtA9o0w4OmlMy1vop
	NlczTgpv8y9D1VXa2iEVq2uiJPobm4+bdU3pi8yBotxPVi6XFKfZ0c6XwwdG4Gw1qk67RJHK1vy
	ekNg0ipx5c3r8UtYyk4TTE6IqOZAGa3RBJl6CHj5dzgReR2vd0KQe1Wci3dF0Y145+Wi9ge5u4n
	L3Pb2MIA0+x1Qzh6Lk2iIDsDgLtunwBO4mxso1MuxSxIkMXMj4HKfhjTUC5a/ZsdtcSOVAxr0Mj
	zEYrsbfPbMxVhQxa1tqc5OdXleq/55q7NUNcFMd30jkjwIf0mvpW8p4C8/pUW8TDCXGpTynLwR8
	EVJY=
X-Received: by 2002:a17:907:1991:b0:c51:24ea:2bd with SMTP id a640c23a62f3a-c59ea826725mr1326444666b.39.1798553920182;
        Tue, 29 Dec 2026 06:18:40 -0800 (PST)
Received: from localhost ([188.146.172.74])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65f07esm882454166b.82.2026.12.29.06.18.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:18:39 -0800 (PST)
Date: Tue, 29 Dec 2026 15:18:39 +0100
From: Bart Chronowski <immersa.bartosz.chronowski@gmail.com>
To: syzbot <syzbot@kernel.org>
Cc: syzkaller-upstream-moderation@googlegroups.com, nogikh@google.com, 
	syzbot@lists.linux.dev
Subject: Re: [PATCH RFC v4] dm: reject empty request-based tables on
 bio-based devices
Message-ID: <xrtoqvm4jy4vd2l64nkuiyy7xf2cvp62pkeclui6adonvtio76@xo2kv7blptbw>
References: <cef641b5-2587-4e10-b734-90c961f6345a@mail.kernel.org>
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
In-Reply-To: <cef641b5-2587-4e10-b734-90c961f6345a@mail.kernel.org>

#syz upstream

On Tue, Dec 29, 2026 at 01:13:13PM +0000, syzbot wrote:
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
> Request-only type inheritance already existed before commit 6936c12cf809,
> and it was restricted to a request-based live device. Commit 6936c12cf809
> moved that handling under the verify_rq_based label so it could also copy
> all_blk_mq. However, that move dropped the request-based check and allowed
> copying a bio-based live type. Later, commit 6a23e05c2fe3 removed the
> legacy request-based I/O path and all_blk_mq, and commit 953923c09fe8
> renamed the remaining mode to DM_TYPE_REQUEST_BASED. Only one request-based
> type remains, so compatible empty request-based tables no longer need to
> copy the live type.
> 
> Remove the live_table type inheritance from the request-based path in
> dm_table_determine_type() while keeping the early return when the device
> list is empty. Since DM_TYPE_REQUEST_BASED is the only request-based mode,
> keeping the selected t->type lets is_valid_type() in table_load() reject
> incompatible bio-based devices. Valid empty request-based tables still pass
> is_valid_type() on request-based devices and keep the empty-device early
> return.
> 
> For table loading, a live bio-based device with an empty request-mode
> multipath table is rejected with EINVAL, a live bio-based device with an
> explicit queue_mode bio multipath table is accepted, and a live
> request-based device with an empty request-mode multipath table is
> accepted, including table replacement. This has been confirmed in
> validation testing.
> 
> Fixes: 6936c12cf809 ("dm table: fix 'all_blk_mq' inconsistency when an empty table is loaded")
> Assisted-by: Gemini:gemini-helium Gemini:gemini-3.8-flash syzbot
> Reported-by: syzbot+f6d204856e6c74e2d2e6@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=f6d204856e6c74e2d2e6
> Link: https://syzkaller.appspot.com/ai_job?id=c3ba3e76-0a32-4962-9555-e09a42e2acd4
> To: "Alasdair Kergon" <agk@redhat.com>
> To: "Benjamin Marzinski" <bmarzins@redhat.com>
> To: <dm-devel@lists.linux.dev>
> To: "Mikulas Patocka" <mpatocka@redhat.com>
> To: "Mike Snitzer" <snitzer@kernel.org>
> Cc: <stable@vger.kernel.org>
> 
> ---
> v4:
> - Removed the automated assistance sentence from the commit message.
> 
> v3:
> - No code changes from the previous version.
> - Added brief history of the request-based type inheritance in
> dm_table_determine_type() (commits 6936c12cf809, 6a23e05c2fe3, and
> 953923c09fe8).
> - Clarified that keeping the selected t->type lets is_valid_type() reject
> bio-based mismatches while preserving valid empty request-based tables and
> the empty-device early return.
> - Added the three validated table-load outcomes and confirmation statement.
> https://lore.kernel.org/all/59b33fe4-404f-481d-a595-c3dfb1bc0172@mail.kernel.org/T/
> 
> v2:
> - Removed the drivers/md/dm-mpath.c nopath_timer change and kept only the
> drivers/md/dm-table.c fix
> - Updated the commit description to remove the nopath_timer rationale and
> focus on the empty request-based table admission defect
> - Expressed generated-content disclosure as ordinary prose instead of using
> an Assisted-by trailer
> https://lore.kernel.org/all/4408819f-d75e-44ca-bae5-8e5b4687d032@mail.kernel.org/T/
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
