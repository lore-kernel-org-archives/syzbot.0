Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798549307;
	b=TjR/IFY0uRaXZ+4GlF8oEi3Ok3cZmcILoGiaUYkLQa0l/UFCp/Un++FRJf2v7DjiTKbj
	 3CYEU4V8hDlYYzRHTkEe2NJZ6PS0hgFpYsBcU2u7T0/ERDm2u0SP3t4qB8vfL+AGeKJ8/
	 dBgWstPbWQkZ5/rF4SN2+HQmRavJOaUB5cSabzVCuYVBiVPx64MKBJiJET41y79SpQnRI
	 6usmAjlgX+26VJREgdQ5ngrZ8Vx43qTJ12XbwLVzL1yO0DE/A16KX5aEq5p9gLP0jLxhY
	 mxUYuoO/j0h8e49e79pWarr7m8f0chRRXabHSKeYJel5aKfB/rGUsOSCT7chgxPaZmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=UgS33mALPtdVO5uAg0bHmB6+NccApaaTjvRtXGpy6kU=;
	b=vsr/TRZnKutXsX0ivs7dchcf9NXHrciyPGFyaOYcpPpvPYRx9oEdezTzVgjJu8TnPkEd
	 PJCJ6QJLI2iI3BTI67sb9bXPwUjIFegza2HdlJBJxj3yF4z9TwDJu6QI7BS6gFvTUL5S2
	 eZayHfDaZPj4YNHJ/zO+UT5YaS3Vjtb/HJXk7BmRF5sDAmoVIVum2HSELIeGtqgRBTYH8
	 WsD5BRhXGiu0SufNB2eKxdsN2uO+RapoFibGxRa4kDaA4AQ6mSeeQAss3YyaulUbDYCSA
	 0pPbE8BlXS2Th9HZnm6cXAky0EO6I/LAhuBPdVmKDRJnD1LRP3u4zgitz75E/0YekeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bhK5WaoA;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9331606A31F
	for <syzbot@lists.linux.dev>; Tue, 29 Dec 2026 13:01:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9331606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bhK5WaoA
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c598f0c533fso872241166b.0
        for <syzbot@lists.linux.dev>; Tue, 29 Dec 2026 05:01:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798549305; x=1799154105; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UgS33mALPtdVO5uAg0bHmB6+NccApaaTjvRtXGpy6kU=;
        b=bhK5WaoAeedd/qexx8x2mlh/ySnjpOJtmo0l2vfEhgVMkg4D+fnBEHE7CLI0z8Tmnm
         01NQaXnwymBcSEIxrx9Ktfj0T7shX1LEEjiDFla5efgwp0C4HxueHRmuDaHPpZ+0cfpN
         KiDZx8ehR/w3AixZqWblNhEIXgh/n0ZKXuRzcoZ48BZ1w3/VW5KgXukKJvnCiY0yBkkT
         Kgg3FdkTEhaR7FNolp2ssfhQ0ewUIaKdmUIcv54rrynmd5I3iJKdCkbutkLTfR6vDxsA
         jgFjKaq21NEtnEg5peUjs+paRVRpK94QjRxqtTM/sTAFs3D6iOuGdcAX5y2XP2nKIKrf
         zAZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798549305; x=1799154105;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UgS33mALPtdVO5uAg0bHmB6+NccApaaTjvRtXGpy6kU=;
        b=oTXyyTcuuO9C4iqjALjSuQ3oVU+1PKgIvh5ox1p4sCt/SlpuEhpVYC931nhGmQ5wI9
         dmt8ytTsvo/UiLzQALYAac09MReOxFTrzaxT/J9ocsv+RwHyA1fTKDqN7mvM6qtRgBcG
         xCJPQAZFCGpkyEL5DVyj3oc0jHdtcPheCuDqK6GLtjgqve1dixDCxrj6iWwSov4mn1bp
         ZY7SoTdaPqRENCki/2u6f9KaF+tufY0/30+PgUoGr/Ae0+QGrSI1TmyJl5zrfe7OisQh
         ffdmA1PNdrkCYOQkFo/UgDRAxIZiMq55vb4OMvkwfvWMpBuJDZXKqgyFXMdOdZZ5cLEl
         96hw==
X-Forwarded-Encrypted: i=1; AL+hErGAmGBbjswzdJBqIlouoqi2Ci5/bIriPbvoc+UWKhBGd0mCHts8Arhyl+rMa5y6jem12ox61y0=@lists.linux.dev
X-Gm-Message-State: AB4q+uHTkzC9TA/gcHYKws0MkDSQ1MZhsPAcmuB7R4twe6dKPdZ+MreI
	+CHLvz7s2ZhN6X3GanGmM8dB/mcC5x0ZedUa7f9cnNWOOifo6z5fus9fRl/uMw==
X-Gm-Gg: AZFdTZcf4SGskNYP+946sQk6gbYuA41Aa7GDzdjmWnydryEnhSt1Zn844YbBPtORVrL
	Qk4YgUhpF5JTagZqimnYBQD8yWOY6YlSLoo10HJUwcbwRGEqWznScCti6KbxK/CeE2PfKpic0Ww
	9CpM3eljWZSPppuiVcGK7JL4KOndG33QE3NpLF/B9ErmjdHCCuP1rPgeRMpNtMp7ShOctuxtu3z
	t64sb8dhCYywsmNdlmdyMCb/I4SgQAtEArXm5qy/ERT12m16aI6dMWaXt8q+eE9h2mNhY9IvjWO
	GLS9IrXbTI8EC9p4mB1Dj9xz4s6taAIBeD6z83thMAA6cR+nOdwrPytikkesIT7wnfmWIaabnFA
	yI9Ols7JVLlbc7mAvri5SjIQx/MW7LKCdKnttpL6g198nwdGVxlRKpsJVjpBOgFdqlEpTdXA+kF
	3C5YGQkt9SEWlhZLkIeyJ5IwOcWM75c06WXrYf82kZX6fHaRRQDu5rKDdc3pN1enBxm1Haiuobd
	ofHQZ+ad8Pjb48vr4WzTfS9mz5wV0ira+DD6hs3oS5zLyW13OVlv3UgCW+41IHW0RGiqGCwzE+/
	aTKN6TfwiTLxsZIw/f1eBYjxsrPKHXpgXR7UMgop2OdLmY0t27qaLfbDxSsdJhavw9Bzrg8ZMSK
	Rug4=
X-Received: by 2002:a17:907:86a1:b0:c59:a6fe:73f8 with SMTP id a640c23a62f3a-c59ea810dffmr1422049866b.19.1798549304688;
        Tue, 29 Dec 2026 05:01:44 -0800 (PST)
Received: from localhost ([188.146.172.74])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b54sm855037266b.23.2026.12.29.05.01.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:01:44 -0800 (PST)
Date: Tue, 29 Dec 2026 14:01:43 +0100
From: Bart Chronowski <immersa.bartosz.chronowski@gmail.com>
To: syzbot <syzbot@kernel.org>
Cc: syzkaller-upstream-moderation@googlegroups.com, nogikh@google.com, 
	syzbot@lists.linux.dev
Subject: Re: [PATCH RFC v3] dm: reject empty request-based tables on
 bio-based devices
Message-ID: <x5ghqmiok6hvoyb476debpcsjb5ev5l4yzox7y5tj3gea3hq4w@2wo7gik6ixt7>
References: <59b33fe4-404f-481d-a595-c3dfb1bc0172@mail.kernel.org>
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
In-Reply-To: <59b33fe4-404f-481d-a595-c3dfb1bc0172@mail.kernel.org>

Remove "This patch and commit description were prepared with automated assistance"
from commit msg.

Kind Regards,
BART CHRONOWSKI

On Fri, Dec 25, 2026 at 03:18:15PM +0000, syzbot wrote:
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
> This patch and commit description were prepared with automated assistance.
> 
> Fixes: 6936c12cf809 ("dm table: fix 'all_blk_mq' inconsistency when an empty table is loaded")
> Assisted-by: Gemini:gemini-helium Gemini:gemini-3.8-flash syzbot
> Reported-by: syzbot+f6d204856e6c74e2d2e6@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=f6d204856e6c74e2d2e6
> Link: https://syzkaller.appspot.com/ai_job?id=729e4ce0-dc71-4afd-bb88-91bd29d190bd
> To: "Alasdair Kergon" <agk@redhat.com>
> To: "Benjamin Marzinski" <bmarzins@redhat.com>
> To: <dm-devel@lists.linux.dev>
> To: "Mikulas Patocka" <mpatocka@redhat.com>
> To: "Mike Snitzer" <snitzer@kernel.org>
> Cc: <stable@vger.kernel.org>
> 
> ---
> v3:
> - No code changes from the previous version.
> - Added brief history of the request-based type inheritance in
> dm_table_determine_type() (commits 6936c12cf809, 6a23e05c2fe3, and
> 953923c09fe8).
> - Clarified that keeping the selected t->type lets is_valid_type() reject
> bio-based mismatches while preserving valid empty request-based tables and
> the empty-device early return.
> - Added the three validated table-load outcomes and confirmation statement.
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
